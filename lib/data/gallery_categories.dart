import '../models/gallery_category.dart';

const galleryCategories = [
  GalleryCategory(
    id: 'conservation',
    title: 'Conservation',
    description:
        'Conservation photographs from WCLA’s official monument gallery.',
    sourceUrl: 'https://walledcitylahore.gop.pk/consevation-gallery/',
    photos: [
      GalleryPhoto(
        asset: 'assets/gallery/conservation-wazir-khan-1.jpg',
        caption: 'Wazir Khan Mosque',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/conservation-wazir-khan-2.jpg',
        caption: 'Wazir Khan Mosque conservation',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/conservation-wazir-khan-3.jpg',
        caption: 'Wazir Khan Mosque conservation',
      ),
      GalleryPhoto(
        asset: 'assets/places/shahi-hammam.jpg',
        caption: 'Shahi Hammam conservation',
      ),
    ],
  ),
  GalleryCategory(
    id: 'infrastructure',
    title: 'Infrastructure',
    description:
        'Photographs documenting WCLA infrastructure packages and work in '
        'the historic city.',
    sourceUrl: 'https://walledcitylahore.gop.pk/infrastructure-gallery/',
    photos: [
      GalleryPhoto(
        asset: 'assets/gallery/infrastructure-package-1-a.jpg',
        caption: 'Infrastructure Package 1',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/infrastructure-package-1-b.jpg',
        caption: 'Infrastructure Package 1',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/infrastructure-package-1-c.jpg',
        caption: 'Infrastructure Package 1',
      ),
      GalleryPhoto(
        asset: 'assets/heritage/streets.jpg',
        caption: 'Streets of the Walled City',
      ),
    ],
  ),
  GalleryCategory(
    id: 'events',
    title: 'Events',
    description: 'Photographs from WCLA’s cultural event galleries.',
    sourceUrl: 'https://walledcitylahore.gop.pk/events-gallery/',
    photos: [
      GalleryPhoto(
        asset: 'assets/events/dastan-goi.jpg',
        caption: 'Dastan Goi',
      ),
      GalleryPhoto(
        asset: 'assets/events/drum-circle.jpg',
        caption: 'Drum Circle at Shalimar Garden',
      ),
      GalleryPhoto(asset: 'assets/events/heer-goi.jpg', caption: 'Heer Goi'),
      GalleryPhoto(
        asset: 'assets/events/heritage-conference.jpg',
        caption: 'Heritage Conference',
      ),
      GalleryPhoto(
        asset: 'assets/events/jashn-shahi-guzargah.jpg',
        caption: 'Jashn Shahi Guzargah',
      ),
      GalleryPhoto(
        asset: 'assets/events/khaba-ustad.jpg',
        caption: 'Khaba Ustad',
      ),
      GalleryPhoto(
        asset: 'assets/events/qawali-night.jpg',
        caption: 'Qawali Night',
      ),
      GalleryPhoto(
        asset: 'assets/events/photo-walk.jpg',
        caption: 'Photo Walk',
      ),
      GalleryPhoto(
        asset: 'assets/events/book-launching.webp',
        caption: 'Book Launching at Lahore Fort',
      ),
    ],
  ),
  GalleryCategory(
    id: 'tours',
    title: 'Tours',
    description: 'Photographs from WCLA guided tours and heritage walks.',
    sourceUrl: 'https://walledcitylahore.gop.pk/tours-gallery/',
    photos: [
      GalleryPhoto(
        asset: 'assets/tours/wekh-androon-lahore.jpg',
        caption: 'Wekh Androon Lahore',
      ),
      GalleryPhoto(
        asset: 'assets/tours/history-by-night.jpg',
        caption: 'History By Night',
      ),
      GalleryPhoto(asset: 'assets/tours/yatra.jpg', caption: 'Yatra'),
      GalleryPhoto(
        asset: 'assets/tours/roshan-galliyan.jpg',
        caption: 'Roshan Galliyan',
      ),
      GalleryPhoto(
        asset: 'assets/tours/havelis-of-lahore.jpg',
        caption: 'Havelis of Lahore',
      ),
    ],
  ),
  GalleryCategory(
    id: 'dignitaries',
    title: 'Dignitaries',
    description:
        'Official WCLA photographs of delegations and distinguished visitors.',
    sourceUrl: 'https://walledcitylahore.gop.pk/dignitaries/',
    photos: [
      GalleryPhoto(
        asset: 'assets/gallery/dignitaries-afd-mission.jpg',
        caption: 'AFD Mission',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/dignitaries-icherisheher-visit.jpg',
        caption: 'Chairman Icherisheher Authority visit',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/dignitaries-iran-delegation.jpg',
        caption: 'Delegation from Iran',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/dignitaries-us-mission.jpg',
        caption: 'US Mission visit to Jahangir Tomb',
      ),
    ],
  ),
  GalleryCategory(
    id: 'vintage-lahore',
    title: 'Vintage Lahore',
    description:
        'Historic photographs of Lahore landmarks from WCLA’s Vintage '
        'Lahore collection.',
    sourceUrl: 'https://walledcitylahore.gop.pk/vintage-lahore-gallery/',
    photos: [
      GalleryPhoto(
        asset: 'assets/gallery/vintage-badshahi-mosque-1.jpg',
        caption: 'Badshahi Mosque — vintage collection',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/vintage-badshahi-mosque-2.jpg',
        caption: 'Badshahi Mosque — vintage collection',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/vintage-kashmiri-gate.jpg',
        caption: 'Kashmiri Gate — vintage collection',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/vintage-sunehri-masjid.jpg',
        caption: 'Sunehri Masjid — vintage collection',
      ),
      GalleryPhoto(
        asset: 'assets/gallery/vintage-lohari-gate.jpg',
        caption: 'Lohari Gate — vintage collection',
      ),
    ],
  ),
];
