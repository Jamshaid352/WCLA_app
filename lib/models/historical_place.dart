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
}
