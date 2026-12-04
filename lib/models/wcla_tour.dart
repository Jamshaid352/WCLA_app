class WclaTour {
  const WclaTour({
    required this.id,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.sourceUrl,
    required this.highlights,
    this.bookingUrl,
    this.schedule,
    this.time,
    this.meetingPoint,
    this.price,
    this.priceNote,
  });

  final String id;
  final String title;
  final String description;
  final String imageAsset;
  final String sourceUrl;
  final String? bookingUrl;
  final List<String> highlights;
  final String? schedule;
  final String? time;
  final String? meetingPoint;
  final String? price;
  final String? priceNote;

  factory WclaTour.fromJson(Map<String, dynamic> json) => WclaTour(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    imageAsset: json['imageAsset'] as String,
    sourceUrl: json['sourceUrl'] as String,
    bookingUrl: json['bookingUrl'] as String?,
    highlights: (json['highlights'] as List<dynamic>).cast<String>(),
    schedule: json['schedule'] as String?,
    time: json['time'] as String?,
    meetingPoint: json['meetingPoint'] as String?,
    price: json['price'] as String?,
    priceNote: json['priceNote'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'imageAsset': imageAsset,
    'sourceUrl': sourceUrl,
    if (bookingUrl != null) 'bookingUrl': bookingUrl,
    'highlights': highlights,
    if (schedule != null) 'schedule': schedule,
    if (time != null) 'time': time,
    if (meetingPoint != null) 'meetingPoint': meetingPoint,
    if (price != null) 'price': price,
    if (priceNote != null) 'priceNote': priceNote,
  };
}
