import '../models/wcla_event.dart';

const wclaEvents = [
  WclaEvent(
    id: 'chandni-raatain',
    title: 'Chandni Raatain',
    description:
        'A moonlit visit to Shalimar Gardens with cultural performances and '
        'music. The official booking page lists Saturday evenings from '
        '31 October 2026; confirm current availability before visiting.',
    imageAsset: 'assets/places/shalimar-garden.png',
    venue: 'Shalimar Gardens, Lahore',
    schedule: 'Every Saturday from 31 October 2026',
    time: '7:00 PM – 9:30 PM',
    price: 'Rs. 2,500 per person',
    sourceUrl: 'https://walledcitylahore.gop.pk/product/chandni-raatain/',
    bookingUrl: 'https://chandniraatain.com/product/chandni-raatain/',
  ),
  WclaEvent(
    id: 'sufi-night-tahseen-sakina',
    title: 'Sufi Night With Tahseen Sakina',
    description:
        'The official calendar marks this Shalimar Gardens concert as past. '
        'The listing describes Sufi music by Tahseen Sakina. WCLA lists '
        '1 November 2025; confirm the official page for its published details.',
    imageAsset: 'assets/events/qawali-night.jpg',
    venue: 'Shalimar Gardens, Lahore',
    schedule: 'Past event · 1 November 2025',
    time: '7:00 PM – 9:00 PM',
    price: 'Rs. 1,000',
    sourceUrl:
        'https://walledcitylahore.gop.pk/event/sufi-night-with-tahseen-sakina/',
    isArchived: true,
  ),
  WclaEvent(
    id: 'tribute-sahir-ludhianvi',
    title: 'A Tribute to Sahir Ludhianvi',
    description:
        'A past poetry gathering honouring Sahir Ludhianvi, with a mushaira '
        'featuring Lahore poets. WCLA lists free entry.',
    imageAsset: 'assets/events/dastan-goi.jpg',
    venue: 'Pak Tea House, Lahore',
    schedule: 'Past event · 28 October 2025',
    time: '2:00 PM – 5:00 PM',
    price: 'Free entry',
    sourceUrl:
        'https://walledcitylahore.gop.pk/event/a-tribute-to-sahir-ludhianvi/',
    isArchived: true,
  ),
  WclaEvent(
    id: 'feel-the-beat-heritage',
    title: 'Feel the Beat of Heritage',
    description:
        'A past Drum Circle and Open Mic night at Shalimar Garden, advertised '
        'with 150 drummers, live music, Balti dance and food stalls.',
    imageAsset: 'assets/events/drum-circle.jpg',
    venue: 'Shalimar Garden, Lahore',
    schedule: 'Past event · 25 October 2025',
    time: '7:00 PM – 9:30 PM',
    price: 'Rs. 500',
    sourceUrl:
        'https://walledcitylahore.gop.pk/event/feel-the-beat-of-heritage-at-shalimar-garden/',
    isArchived: true,
  ),
  WclaEvent(
    id: 'lahore-lahore-hai',
    title: 'Lahore Lahore Hai',
    description:
        'Browse photographs from WCLA’s Lahore Lahore Hai event gallery. '
        'The gallery is an archive and does not list a confirmed upcoming date.',
    imageAsset: 'assets/heritage/walled-city.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/lahore-lahore-hai-event/',
  ),
  WclaEvent(
    id: 'dastan-goi',
    title: 'Dastan Goi',
    description:
        'Explore WCLA’s Dastan Goi event gallery, featuring photographs of '
        'traditional storytelling performances. The page lists an archive, '
        'not a future event schedule.',
    imageAsset: 'assets/events/dastan-goi.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/dastan-goi-event/',
  ),
  WclaEvent(
    id: 'drum-circle',
    title: 'Drum Circle',
    description:
        'WCLA’s event gallery includes photographs of the Drum Circle at '
        'Shalimar Garden. No upcoming date or booking link is listed on the '
        'gallery page.',
    imageAsset: 'assets/events/drum-circle.jpg',
    venue: 'Shalimar Garden (as identified in the WCLA photo gallery)',
    sourceUrl: 'https://walledcitylahore.gop.pk/drum-circle-event/',
  ),
  WclaEvent(
    id: 'heer-goi',
    title: 'Heer Goi',
    description:
        'View WCLA’s Heer Goi event photographs, an event celebrating the '
        'Punjabi storytelling tradition. The gallery does not list a future '
        'date or ticket information.',
    imageAsset: 'assets/events/heer-goi.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/heer-goi-event/',
  ),
  WclaEvent(
    id: 'heritage-conference',
    title: 'Heritage Conference',
    description:
        'WCLA’s Heritage Conference gallery documents a gathering focused '
        'on heritage. Check the official page for any future announcements.',
    imageAsset: 'assets/events/heritage-conference.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/heritage-conference-event/',
  ),
  WclaEvent(
    id: 'jashn-shahi-guzargah',
    title: 'Jashn Shahi Guzargah',
    description:
        'Browse photographs from WCLA’s Jashn Shahi Guzargah event archive. '
        'No upcoming event date or availability is published on the checked '
        'gallery page.',
    imageAsset: 'assets/events/jashn-shahi-guzargah.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/jashan-shahi-guzar-gah-event/',
  ),
  WclaEvent(
    id: 'khaba-ustad',
    title: 'Khaba Ustad',
    description:
        'WCLA’s Khaba Ustad category presents photographs from past events. '
        'The official gallery does not provide an upcoming schedule.',
    imageAsset: 'assets/events/khaba-ustad.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/khaba-ustad-event/',
  ),
  WclaEvent(
    id: 'qawali-night',
    title: 'Qawali Night',
    description:
        'Explore photographs from WCLA’s Qawali Night event gallery. No '
        'upcoming date, venue or booking link was listed on the checked page.',
    imageAsset: 'assets/events/qawali-night.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/qawali-night-event/',
  ),
  WclaEvent(
    id: 'photo-walk',
    title: 'Photo Walk',
    description:
        'WCLA began its photography walks on the Royal Trail in 2012 and '
        'describes them as an annual programme for photographers. The event '
        'gallery does not list a future date.',
    imageAsset: 'assets/events/photo-walk.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/photowalk-event/',
  ),
  WclaEvent(
    id: 'book-launching',
    title: 'Book Launching',
    description:
        'WCLA’s event page documents the launch of “Cultural Mapping of '
        'Walled City of Lahore and Its Lahori Identity,” a book about the '
        'heritage and identity of Old Lahore.',
    imageAsset: 'assets/events/book-launching.webp',
    venue: 'Lahore Fort (as stated on the WCLA event page)',
    sourceUrl: 'https://walledcitylahore.gop.pk/book-ceremony-event/',
  ),
];
