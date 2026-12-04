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

  factory WclaEvent.fromJson(Map<String, dynamic> json) => WclaEvent(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    imageAsset: json['imageAsset'] as String,
    sourceUrl: json['sourceUrl'] as String,
    venue: json['venue'] as String?,
    schedule: json['schedule'] as String?,
    time: json['time'] as String?,
    price: json['price'] as String?,
    bookingUrl: json['bookingUrl'] as String?,
    isArchived: json['isArchived'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'imageAsset': imageAsset,
    'sourceUrl': sourceUrl,
    if (venue != null) 'venue': venue,
    if (schedule != null) 'schedule': schedule,
    if (time != null) 'time': time,
    if (price != null) 'price': price,
    if (bookingUrl != null) 'bookingUrl': bookingUrl,
    'isArchived': isArchived,
  };
}
