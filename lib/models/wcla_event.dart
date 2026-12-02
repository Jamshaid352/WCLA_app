class WclaEvent {
  const WclaEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.sourceUrl,
    this.venue,
    this.schedule,
    this.time,
    this.price,
    this.bookingUrl,
    this.isArchived = false,
  });

  final String id;
  final String title;
  final String description;
  final String imageAsset;
  final String sourceUrl;
  final String? venue;
  final String? schedule;
  final String? time;
  final String? price;
  final String? bookingUrl;
  final bool isArchived;
}
