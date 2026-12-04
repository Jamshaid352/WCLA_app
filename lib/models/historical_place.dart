class HistoricalPlace {
  const HistoricalPlace({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.introduction,
    required this.description,
    required this.location,
    required this.address,
    required this.mapQuery,
    required this.latitude,
    required this.longitude,
    required this.images,
    required this.sourceUrl,
    this.visitingInfo,
  });

  final String id;
  final String title;
  final String subtitle;
  final String introduction;
  final String description;
  final String location;
  final String address;
  final String mapQuery;
  final double latitude;
  final double longitude;
  final List<String> images;
  final String sourceUrl;
  final String? visitingInfo;
  List<String> get displayImages => images.isEmpty ? const [''] : images;

  factory HistoricalPlace.fromJson(Map<String, dynamic> json) =>
      HistoricalPlace(
        id: json['id'] as String,
        title: json['title'] as String,
        subtitle: json['subtitle'] as String,
        introduction: json['introduction'] as String,
        description: json['description'] as String,
        location: json['location'] as String,
        address: json['address'] as String,
        mapQuery: json['mapQuery'] as String,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        images: (json['images'] as List<dynamic>).cast<String>(),
        sourceUrl: json['sourceUrl'] as String,
        visitingInfo: json['visitingInfo'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'subtitle': subtitle,
    'introduction': introduction,
    'description': description,
    'location': location,
    'address': address,
    'mapQuery': mapQuery,
    'latitude': latitude,
    'longitude': longitude,
    'images': images,
    'sourceUrl': sourceUrl,
    if (visitingInfo != null) 'visitingInfo': visitingInfo,
  };
}
