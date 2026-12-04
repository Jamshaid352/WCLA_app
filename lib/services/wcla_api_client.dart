import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';

class WclaApiException implements Exception {
  const WclaApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class WclaApiClient {
  WclaApiClient({http.Client? client, String? baseUrl})
    : _client = client ?? http.Client(),
      _ownsClient = client == null,
      _baseUrl = (baseUrl ?? _configuredBaseUrl).trim();

  static const _configuredBaseUrl = String.fromEnvironment(
    'WCLA_API_BASE_URL',
  );

  final http.Client _client;
  final bool _ownsClient;
  final String _baseUrl;
  String? _adminToken;

  bool get isConfigured => _baseUrl.isNotEmpty;
  bool get isAdminAuthenticated => _adminToken != null;

  Future<List<Map<String, dynamic>>> fetchContent(String collection) async {
    final response = await _client
        .get(_uri('/api/v1/content/$collection'))
        .timeout(const Duration(seconds: 12));
    final decoded = _decodeResponse(response);
    if (decoded is! List) {
      throw const WclaApiException('The content API returned an invalid list.');
    }
    return decoded
        .map(_asRecord)
        .map(_resolveMediaFields)
        .toList(growable: false);
  }

  Future<void> login(String email, String password) async {
    final response = await _client
        .post(
          _uri('/api/v1/admin/login'),
          headers: const {'content-type': 'application/json'},
          body: jsonEncode({'email': email, 'password': password}),
        )
        .timeout(const Duration(seconds: 12));
    final body = _decodeResponse(response);
    if (body is! Map<String, dynamic> ||
        body['access_token'] is! String ||
        (body['access_token'] as String).isEmpty) {
      throw const WclaApiException('The login API returned an invalid token.');
    }
    _adminToken = body['access_token'] as String;
  }

  void logout() => _adminToken = null;

  Future<List<Map<String, dynamic>>> fetchAdminContent(
    String collection,
  ) async {
    final response = await _authorizedRequest(
      'GET',
      '/api/v1/admin/content/$collection',
    );
    final decoded = _decodeResponse(response);
    if (decoded is! List) {
      throw const WclaApiException('The content API returned an invalid list.');
    }
    return decoded
        .map(_asRecord)
        .map(_resolveMediaFields)
        .toList(growable: false);
  }

  Future<Map<String, dynamic>> saveContent(
    String collection,
    Map<String, dynamic> record, {
    required bool isNew,
  }) async {
    final id = record['id'];
    if (id is! String || id.trim().isEmpty) {
      throw const WclaApiException('Content must have a non-empty ID.');
    }
    final method = isNew ? 'POST' : 'PUT';
    final path =
        isNew
            ? '/api/v1/admin/content/$collection'
            : '/api/v1/admin/content/$collection/${Uri.encodeComponent(id)}';
    final response = await _authorizedRequest(
      method,
      path,
      body: jsonEncode(record),
    );
    return _asRecord(_decodeResponse(response));
  }

  Future<void> deleteContent(String collection, String id) async {
    final response = await _authorizedRequest(
      'DELETE',
      '/api/v1/admin/content/$collection/${Uri.encodeComponent(id)}',
    );
    _decodeResponse(response);
  }

  Future<List<Map<String, dynamic>>> seedContent(
    String collection,
    List<Map<String, dynamic>> items,
  ) async {
    final response = await _authorizedRequest(
      'POST',
      '/api/v1/admin/content/$collection/bulk',
      body: jsonEncode({'items': items}),
    );
    final decoded = _decodeResponse(response);
    if (decoded is! List) {
      throw const WclaApiException('The seed API returned an invalid list.');
    }
    return decoded
        .map(_asRecord)
        .map(_resolveMediaFields)
        .toList(growable: false);
  }

  Future<String> uploadImage(XFile file) async {
    final token = _requireToken();
    final request = http.MultipartRequest(
      'POST',
      _uri('/api/v1/admin/uploads'),
    )..headers['authorization'] = 'Bearer $token';
    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        await file.readAsBytes(),
        filename: file.name,
        contentType:
            file.mimeType == null ? null : MediaType.parse(file.mimeType!),
      ),
    );
    final streamedResponse = await _client
        .send(request)
        .timeout(const Duration(seconds: 30));
    final response = await http.Response.fromStream(streamedResponse);
    final body = _decodeResponse(response);
    if (body is! Map<String, dynamic> || body['url'] is! String) {
      throw const WclaApiException('The upload API returned an invalid URL.');
    }
    return resolveMediaUrl(body['url'] as String);
  }

  String resolveMediaUrl(String value) {
    if (!value.startsWith('/media/')) return value;
    return _uri(value).toString();
  }

  Future<http.Response> _authorizedRequest(
    String method,
    String path, {
    String? body,
  }) async {
    final token = _requireToken();
    final headers = <String, String>{'authorization': 'Bearer $token'};
    if (body != null) headers['content-type'] = 'application/json';
    switch (method) {
      case 'GET':
        return _client
            .get(_uri(path), headers: headers)
            .timeout(const Duration(seconds: 12));
      case 'POST':
        return _client
            .post(_uri(path), headers: headers, body: body)
            .timeout(const Duration(seconds: 12));
      case 'PUT':
        return _client
            .put(_uri(path), headers: headers, body: body)
            .timeout(const Duration(seconds: 12));
      case 'DELETE':
        return _client
            .delete(_uri(path), headers: headers)
            .timeout(const Duration(seconds: 12));
      default:
        throw ArgumentError.value(method, 'method');
    }
  }

  String _requireToken() {
    final token = _adminToken;
    if (token == null) {
      throw const WclaApiException('Sign in as an admin to continue.');
    }
    return token;
  }

  Uri _uri(String path) {
    if (!isConfigured) {
      throw const WclaApiException(
        'The API is not configured. Set WCLA_API_BASE_URL when building the app.',
      );
    }
    final base = _baseUrl.replaceFirst(RegExp(r'/+$'), '');
    return Uri.parse('$base$path');
  }

  dynamic _decodeResponse(http.Response response) {
    dynamic decoded;
    if (response.body.isNotEmpty) {
      try {
        decoded = jsonDecode(response.body);
      } on FormatException {
        throw const WclaApiException('The API returned invalid JSON.');
      }
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final detail =
          decoded is Map<String, dynamic> && decoded['detail'] is String
              ? decoded['detail'] as String
              : 'Request failed (${response.statusCode}).';
      throw WclaApiException(detail);
    }
    return decoded;
  }

  Map<String, dynamic> _asRecord(dynamic value) {
    if (value is! Map) {
      throw const WclaApiException('The API returned an invalid content item.');
    }
    return value.map((key, value) => MapEntry(key.toString(), value));
  }

  Map<String, dynamic> _resolveMediaFields(Map<String, dynamic> record) =>
      record.map((key, value) => MapEntry(key, _resolveMediaValue(value)));

  dynamic _resolveMediaValue(dynamic value) {
    if (value is String) return resolveMediaUrl(value);
    if (value is List) return value.map(_resolveMediaValue).toList();
    if (value is Map) {
      return value.map(
        (key, nestedValue) =>
            MapEntry(key.toString(), _resolveMediaValue(nestedValue)),
      );
    }
    return value;
  }

  void close() {
    if (_ownsClient) _client.close();
  }
}
