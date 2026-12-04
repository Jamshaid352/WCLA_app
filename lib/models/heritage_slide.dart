class HeritageSlide {
  const HeritageSlide({
    required this.title,
    required this.location,
    required this.image,
    required this.description,
  });

  final String title;
  final String location;
  final String image;
  final String description;

  factory HeritageSlide.fromJson(Map<String, dynamic> json) => HeritageSlide(
    title: json['title'] as String,
    location: json['location'] as String,
    image: json['image'] as String,
    description: json['description'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-'),
    'title': title,
    'location': location,
    'image': image,
    'description': description,
  };
}

const heritageSlides = [
  HeritageSlide(
    title: 'Lahore Fort',
    location: 'Walled City, Lahore',
    image: 'assets/places/lahore-fort.png',
    description:
        'Discover the Lahore Fort, a landmark of Mughal architecture and a '
        'UNESCO World Heritage Site in the heart of the Walled City.',
  ),
  HeritageSlide(
    title: 'Shalimar Garden',
    location: 'Lahore',
    image: 'assets/places/shalimar-garden.png',
    description:
        'Explore the historic Shalimar Garden, celebrated for its Mughal '
        'terraces, flowing water, and carefully designed landscapes.',
  ),
  HeritageSlide(
    title: 'Walled City of Lahore',
    location: 'Lahore',
    image: 'assets/heritage/walled-city.jpg',
    description:
        'Explore the historic quarters, lively bazaars and living heritage '
        'of Lahore’s Walled City.',
  ),
  HeritageSlide(
    title: 'Wazir Khan Mosque',
    location: 'Delhi Gate, Walled City of Lahore',
    image: 'assets/places/wazir-khan-mosque.jpg',
    description:
        'Discover the richly decorated Mughal mosque on the historic Royal '
        'Trail.',
  ),
  HeritageSlide(
    title: 'Shahdara Complex',
    location: 'Shahdara, Lahore',
    image: 'assets/places/shahdara-complex.jpg',
    description:
        'Visit a Mughal funerary landscape by the Ravi, including the tomb '
        'of Emperor Jahangir.',
  ),
  HeritageSlide(
    title: 'Badshahi Mosque',
    location: 'Fort Road, Lahore',
    image: 'assets/places/badshahi-mosque.png',
    description: 'Admire the monumental Mughal mosque opposite Lahore Fort.',
  ),
];
