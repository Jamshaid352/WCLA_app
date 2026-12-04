import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../state/app_content_store.dart';
import '../theme/app_colors.dart';
import '../services/wcla_api_client.dart';
import 'shoot_rates_screen.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _collection = AppContentStore.collections.first;
  List<Map<String, dynamic>> _records = const [];
  bool _isBusy = false;
  bool _obscurePassword = true;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final store = AppContentScope.of(context);
    final api = store.apiClient;
    if (!api.isConfigured) {
      setState(() {
        _error =
            'The API is not configured. Build the app with '
            'WCLA_API_BASE_URL set to your backend address.';
      });
      return;
    }

    setState(() {
      _isBusy = true;
      _error = null;
    });
    try {
      await api.login(_emailController.text.trim(), _passwordController.text);
      _passwordController.clear();
      await _loadCollection();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _loadCollection() async {
    final api = AppContentScope.of(context).apiClient;
    setState(() {
      _isBusy = true;
      _error = null;
    });
    try {
      final records = await api.fetchAdminContent(_collection);
      if (mounted) setState(() => _records = records);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _selectCollection(String? value) async {
    if (value == null || value == _collection) return;
    setState(() {
      _collection = value;
      _records = const [];
    });
    await _loadCollection();
  }

  Future<void> _createOrEdit({Map<String, dynamic>? existing}) async {
    final store = AppContentScope.of(context);
    final api = store.apiClient;
    final controller = TextEditingController(
      text: const JsonEncoder.withIndent('  ').convert(
        existing ?? _newRecordTemplate(_collection),
      ),
    );
    final formKey = GlobalKey<FormState>();
    var saving = false;
    String? editorError;
    final record = await showDialog<Map<String, dynamic>>(
      context: context,
      builder:
          (dialogContext) => StatefulBuilder(
            builder:
                (dialogContext, setDialogState) => AlertDialog(
                  title: Text(existing == null ? 'Add item' : 'Edit item'),
                  content: SizedBox(
                    width: 560,
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Edit this item as JSON. Keep the required "id" '
                            'and "title" fields.',
                            style: Theme.of(dialogContext).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 12),
                          Flexible(
                            child: TextFormField(
                              controller: controller,
                              minLines: 10,
                              maxLines: 15,
                              keyboardType: TextInputType.multiline,
                              decoration: const InputDecoration(
                                labelText: 'Content fields (JSON)',
                                alignLabelWithHint: true,
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                try {
                                  final decoded = jsonDecode(value ?? '');
                                  if (decoded is! Map<String, dynamic>) {
                                    return 'Enter a JSON object.';
                                  }
                                  if (decoded['id'] is! String ||
                                      (decoded['id'] as String).trim().isEmpty) {
                                    return 'Enter a non-empty id.';
                                  }
                                  if (decoded['title'] is! String ||
                                      (decoded['title'] as String)
                                          .trim()
                                          .isEmpty) {
                                    return 'Enter a non-empty title.';
                                  }
                                } on FormatException {
                                  return 'Check the JSON syntax.';
                                }
                                return null;
                              },
                            ),
                          ),
                          if (editorError != null) ...[
                            const SizedBox(height: 8),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                editorError!,
                                style: TextStyle(color: Theme.of(
                                  dialogContext,
                                ).colorScheme.error),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed:
                          saving
                              ? null
                              : () => Navigator.pop(dialogContext),
                      child: const Text('Cancel'),
                    ),
                    OutlinedButton.icon(
                      onPressed:
                          saving
                              ? null
                              : () async {
                                try {
                                  final file = await ImagePicker().pickImage(
                                    source: ImageSource.gallery,
                                    imageQuality: 88,
                                  );
                                  if (file == null) return;
                                  final url = await api.uploadImage(file);
                                  final json = jsonDecode(controller.text);
                                  if (json is! Map<String, dynamic>) {
                                    throw const FormatException(
                                      'The content JSON must be an object.',
                                    );
                                  }
                                  controller.text = const JsonEncoder
                                      .withIndent('  ')
                                      .convert(
                                        _applyUploadedImage(
                                          _collection,
                                          json,
                                          url,
                                        ),
                                      );
                                  setDialogState(() => editorError = null);
                                } on Exception catch (error) {
                                  setDialogState(
                                    () => editorError = error.toString(),
                                  );
                                }
                              },
                      icon: const Icon(Icons.upload_file_outlined),
                      label: const Text('Upload image'),
                    ),
                    FilledButton(
                      onPressed:
                          saving
                              ? null
                              : () {
                                if (!formKey.currentState!.validate()) return;
                                setDialogState(() => saving = true);
                                final decoded = jsonDecode(controller.text);
                                Navigator.pop(
                                  dialogContext,
                                  Map<String, dynamic>.from(decoded as Map),
                                );
                              },
                      child:
                          saving
                              ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                              : const Text('Save'),
                    ),
                  ],
                ),
          ),
    );
    controller.dispose();
    if (record == null || !mounted) return;

    setState(() {
      _isBusy = true;
      _error = null;
    });
    try {
      await api.saveContent(
        _collection,
        record,
        isNew: existing == null,
      );
      await _loadCollection();
      await store.refresh();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _delete(Map<String, dynamic> record) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete item?'),
            content: Text(
              '“${record['title'] ?? record['id']}” will be removed from the app.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
                child: const Text('Delete'),
              ),
            ],
          ),
    );
    if (confirmed != true || !mounted) return;

    final store = AppContentScope.of(context);
    final api = store.apiClient;
    final id = record['id'];
    if (id is! String) {
      setState(() => _error = 'Cannot delete an item without an id.');
      return;
    }
    setState(() {
      _isBusy = true;
      _error = null;
    });
    try {
      await api.deleteContent(_collection, id);
      await _loadCollection();
      await store.refresh();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _importBundledContent() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Import starter content?'),
            content: const Text(
              'This adds bundled items only to empty collections. Existing '
              'server content will not be overwritten.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Import'),
              ),
            ],
          ),
    );
    if (confirmed != true || !mounted) return;
    final store = AppContentScope.of(context);
    setState(() {
      _isBusy = true;
      _error = null;
    });
    try {
      await store.importBundledContent(
        extraRecords: {'shoot_rates': ShootRatesScreen.bundledRecords},
      );
      await _loadCollection();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  void _logout() {
    AppContentScope.of(context).apiClient.logout();
    setState(() {
      _records = const [];
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final api = AppContentScope.of(context).apiClient;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: const Text('Admin panel'),
        actions: [
          if (api.isAdminAuthenticated)
            IconButton(
              tooltip: 'Sign out',
              onPressed: _isBusy ? null : _logout,
              icon: const Icon(Icons.logout_rounded),
            ),
        ],
      ),
      body:
          api.isAdminAuthenticated
              ? _buildContentManager()
              : _buildLogin(),
      floatingActionButton:
          api.isAdminAuthenticated
              ? FloatingActionButton.extended(
                onPressed: _isBusy ? null : () => _createOrEdit(),
                icon: const Icon(Icons.add),
                label: const Text('Add item'),
              )
              : null,
    );
  }

  Widget _buildLogin() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Card(
            color: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: AppColors.border),
            ),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.admin_panel_settings_outlined,
                      color: AppColors.copper,
                      size: 44,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Administrator sign in',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.ink,
                        fontFamily: 'serif',
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Visitors can use the app without an account. Sign in '
                      'only to manage its content.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.username],
                      decoration: const InputDecoration(
                        labelText: 'Admin email',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      autofillHints: const [AutofillHints.password],
                      onSubmitted: (_) => _isBusy ? null : _login(),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                          onPressed:
                              () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        _error!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _isBusy ? null : _login,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.brown,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child:
                          _isBusy
                              ? const SizedBox(
                                width: 19,
                                height: 19,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                              : const Text('Sign in'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContentManager() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(17, 12, 17, 5),
          child: Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _collection,
                  decoration: const InputDecoration(
                    labelText: 'Content section',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final collection in AppContentStore.collections)
                      DropdownMenuItem(
                        value: collection,
                        child: Text(_collectionLabel(collection)),
                      ),
                  ],
                  onChanged: _isBusy ? null : _selectCollection,
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: 'Refresh',
                onPressed: _isBusy ? null : _loadCollection,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: _isBusy ? null : _importBundledContent,
              icon: const Icon(Icons.download_for_offline_outlined),
              label: const Text('Import starter content'),
            ),
          ),
        ),
        if (_error != null)
          MaterialBanner(
            content: Text(_error!),
            leading: const Icon(Icons.error_outline),
            actions: [
              TextButton(
                onPressed: () => setState(() => _error = null),
                child: const Text('Dismiss'),
              ),
            ],
          ),
        if (_isBusy) const LinearProgressIndicator(),
        Expanded(
          child:
              _records.isEmpty && !_isBusy
                  ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(
                        'No ${_collectionLabel(_collection).toLowerCase()} '
                        'items yet. Add one or import starter content.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                  : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: _records.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final record = _records[index];
                      final id = record['id']?.toString() ?? 'No ID';
                      final title = record['title']?.toString() ?? id;
                      final published = record['published'] != false;
                      return Card(
                        margin: EdgeInsets.zero,
                        color: AppColors.surface,
                        child: ListTile(
                          title: Text(title),
                          subtitle: Text(
                            '$id${published ? '' : ' · Draft'}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          leading: Icon(
                            published
                                ? Icons.article_outlined
                                : Icons.edit_note_outlined,
                            color: AppColors.copper,
                          ),
                          trailing: PopupMenuButton<String>(
                            onSelected: (action) {
                              if (action == 'edit') {
                                _createOrEdit(existing: record);
                              } else if (action == 'delete') {
                                _delete(record);
                              }
                            },
                            itemBuilder:
                                (_) => const [
                                  PopupMenuItem(
                                    value: 'edit',
                                    child: Text('Edit'),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Text('Delete'),
                                  ),
                                ],
                          ),
                          onTap: () => _createOrEdit(existing: record),
                        ),
                      );
                    },
                  ),
        ),
      ],
    );
  }

  String _collectionLabel(String value) => value
      .split('_')
      .map((word) => word.isEmpty ? word : '${word[0].toUpperCase()}${word.substring(1)}')
      .join(' ');

  Map<String, dynamic> _newRecordTemplate(String collection) {
    final record = <String, dynamic>{
      'id': '',
      'title': '',
      'description': '',
      'published': true,
    };
    switch (collection) {
      case 'events':
      case 'heritage_categories':
        record['imageAsset'] = '';
        record['sourceUrl'] = '';
        record['places'] = <Map<String, dynamic>>[];
      case 'tours':
        record['imageAsset'] = '';
        record['sourceUrl'] = '';
        record['highlights'] = <String>[];
      case 'heritage_slides':
        record['image'] = '';
        record['location'] = '';
      case 'places':
        record['subtitle'] = '';
        record['introduction'] = '';
        record['location'] = '';
        record['address'] = '';
        record['mapQuery'] = '';
        record['latitude'] = 0.0;
        record['longitude'] = 0.0;
        record['images'] = <String>[];
        record['sourceUrl'] = '';
      case 'projects':
        record['image'] = '';
        record['iconCodePoint'] = Icons.account_balance_outlined.codePoint;
        record['accentValue'] = AppColors.gold.toARGB32();
        record['details'] = <String>[];
        record['gallery'] = <Map<String, String>>[];
        record['sourceUrl'] = '';
      case 'galleries':
        record['photos'] = <Map<String, String>>[];
        record['sourceUrl'] = '';
      case 'transport':
      case 'publications':
      case 'virtual_tours':
        record['image'] = '';
        record['url'] = '';
      case 'shoot_rates':
        record['category'] = 'bridal';
        record['price'] = '';
        record['details'] = '';
        record['productSlug'] = '';
      case 'site_content':
        record['key'] = '';
        record['value'] = '';
      default:
        break;
    }
    return record;
  }

  Map<String, dynamic> _applyUploadedImage(
    String collection,
    Map<String, dynamic> source,
    String url,
  ) {
    final record = Map<String, dynamic>.from(source);
    switch (collection) {
      case 'events':
      case 'heritage_categories':
        record['imageAsset'] = url;
      case 'tours':
        record['imageAsset'] = url;
      case 'heritage_slides':
        record['image'] = url;
      case 'projects':
      case 'transport':
      case 'publications':
      case 'virtual_tours':
        record['image'] = url;
      case 'places':
        final images = List<String>.from(record['images'] as List? ?? const []);
        if (images.isEmpty) {
          images.add(url);
        } else {
          images[0] = url;
        }
        record['images'] = images;
      case 'galleries':
        final photos = List<Map<String, dynamic>>.from(
          (record['photos'] as List? ?? const []).map(
            (photo) => Map<String, dynamic>.from(photo as Map),
          ),
        );
        final firstPhoto = {'asset': url, 'caption': record['title'] ?? ''};
        if (photos.isEmpty) {
          photos.add(firstPhoto);
        } else {
          photos[0] = {...photos[0], 'asset': url};
        }
        record['photos'] = photos;
      default:
        throw const WclaApiException(
          'Image upload is not used by this content section.',
        );
    }
    return record;
  }
}
