import '../models/wcla_tour.dart';

const wclaTours = [
  WclaTour(
    id: 'wekh-androon-lahore',
    title: 'Wekh Androon Lahore',
    description:
        'A weekend cultural walking tour through Androon Lahore, with '
        'historic lanes, monuments, crafts, performances and Lahori brunch.',
    imageAsset: 'assets/tours/wekh-androon-lahore.jpg',
    sourceUrl:
        'https://walledcitylahore.gop.pk/book-tours/wekh-androon-lahore/',
    bookingUrl: 'https://walledcitylahore.gop.pk/product/wekh-androon-lahore/',
    schedule: 'Weekends',
    time: '10:00 AM – 2:00 PM',
    meetingPoint: 'Delhi Gate',
    price: 'Rs. 2,500',
    highlights: [
      'Delhi Gate and the historic lanes of Androon Lahore',
      'Shahi Hammam and Wazir Khan Mosque',
      'Havelis, craft bazaar and cultural performances',
      'Lahori brunch and a Rangeela Rickshaw ride',
    ],
  ),
  WclaTour(
    id: 'history-by-night',
    title: 'History By Night',
    description:
        'An evening heritage experience among Lahore’s illuminated historic '
        'landmarks. The official page lists a two-hour evening time slot.',
    imageAsset: 'assets/tours/history-by-night.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/book-tours/history-by-night/',
    bookingUrl: 'https://www.historybynight.com/product/history-by-night/',
    time: '7:30 PM – 9:30 PM',
    price: 'Rs. 2,800 per person',
    highlights: [
      'An evening visit to Lahore’s historic setting',
      'The official WCLA page links to a map for the tour location',
    ],
  ),
  WclaTour(
    id: 'hidden-places-lahore-fort',
    title: 'Hidden Places of Lahore Fort',
    description:
        'A guided look at lesser-seen spaces inside Lahore Fort, from historic '
        'gates and chambers to water channels and the Picture Wall.',
    imageAsset: 'assets/tours/hidden-places-fort.jpg',
    sourceUrl:
        'https://walledcitylahore.gop.pk/book-tours/hidden-places-lahore-fort/',
    bookingUrl:
        'https://walledcitylahore.gop.pk/product/hidden-places-of-lahore-fort/',
    meetingPoint: 'Picture Wall, Kala Burj',
    price: 'Rs. 2,000',
    highlights: [
      'Arzgah, Kala Burj and Akbari Gate',
      'Akbari Hammam and Akbari Mahal',
      'Sheesh Mahal attic rooms and summer palace basements',
      'Mughal water channels and historic barracks',
    ],
  ),
  WclaTour(
    id: 'roshan-galliyan',
    title: 'Roshan Galliyan',
    description:
        'A guided night walk through the lively lanes of the Walled City, '
        'with historic sites, cultural performances and qawwali.',
    imageAsset: 'assets/tours/roshan-galliyan.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/book-tours/roshan-galliyan/',
    bookingUrl: 'https://walledcitylahore.gop.pk/product/roshan-galliyan/',
    meetingPoint: 'Delhi Gate',
    price: 'Rs. 2,500',
    highlights: [
      'Delhi Gate, Shahi Hammam and historic bazaars',
      'Gali Surjan Singh and historic houses',
      'Wazir Khan Mosque and Craft Ghar',
      'Refreshments and qawwali at Chowk Wazir Khan',
    ],
  ),
  WclaTour(
    id: 'yatra',
    title: 'Yatra',
    description:
        'A guided tour focused on Sikh heritage in the Walled City, visiting '
        'Janam Asthans and historic samadhis.',
    imageAsset: 'assets/tours/yatra.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/book-tours/yatra/',
    bookingUrl: 'https://walledcitylahore.gop.pk/product/yatra/',
    meetingPoint: 'Fort Road, Food Street',
    price: 'Rs. 3,000',
    highlights: [
      'Janam Asthan of Guru Ram Das',
      'Samadhi of Guru Arjun Dev',
      'Samadhis of Maharaja Ranjeet Singh and Maharaja Kharak Singh',
      'Samadhi of Kanwar Nau Nehal Singh',
    ],
  ),
  WclaTour(
    id: 'museum-mystery',
    title: 'Museum Mystery',
    description:
        'Discover museum collections and galleries in Lahore, including '
        'historical displays and collections connected with the city’s past.',
    imageAsset: 'assets/tours/museum-mystery.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/book-tours/museum-mystery/',
    bookingUrl: 'https://walledcitylahore.gop.pk/product/museum-mystery/',
    meetingPoint: 'National History Museum',
    price: 'Rs. 2,000',
    highlights: [
      'National History Museum',
      'Gallery at Badshahi Masjid',
      'Mughal Art Gallery and Armory Gallery',
      'Princes Bomba’s Collection',
    ],
  ),
  WclaTour(
    id: 'tales-of-taxali',
    title: 'Tales of Taxali',
    description:
        'Explore the stories and historic places around Taxali Gate, with '
        'heritage houses, bazaars and a cultural performance.',
    imageAsset: 'assets/tours/tales-of-taxali.jpg',
    sourceUrl:
        'https://walledcitylahore.gop.pk/book-tours/the-tales-of-taxali/',
    bookingUrl: 'https://walledcitylahore.gop.pk/product/tales-of-taxali/',
    meetingPoint: 'Fort Road, Food Street',
    price: 'Rs. 2,500',
    highlights: [
      'Taxali Gate and Sheikhupurian Bazaar',
      'Houses associated with Noor Jehan and Sir Ganga Ram',
      'Haveli Barood Khana',
      'Dhool performance at Food Street',
    ],
  ),
  WclaTour(
    id: 'havelis-of-lahore',
    title: 'Havelis of Lahore',
    description:
        'A guided tour of historic havelis in Androon Lahore, with a route '
        'through traditional residences, markets and a museum.',
    imageAsset: 'assets/tours/havelis-of-lahore.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/book-tours/havelis-of-lahore/',
    bookingUrl: 'https://walledcitylahore.gop.pk/product/havelis-of-lahore/',
    meetingPoint: 'Fort Road, Food Street',
    price: 'Rs. 5,000',
    priceNote: 'Official page says price includes brunch at Cooco’s Den.',
    highlights: [
      'Mubarik Haveli and Haveli Wajid Ali Shah',
      'Haveli Nau Nehal Singh and Haveli Barood Khana',
      'Fakir Khana Museum and Naqsh Art School',
      'Rangeela Rickshaw ride',
    ],
  ),
  WclaTour(
    id: 'explore-lohari-gate',
    title: 'Explore the Lohari Gate',
    description:
        'A guided route through the Lohari Gate quarter and its historic '
        'markets, architecture and traditional crafts.',
    imageAsset: 'assets/tours/lohri-gate.jpg',
    sourceUrl:
        'https://walledcitylahore.gop.pk/book-tours/explore-the-lohari-gate/',
    bookingUrl:
        'https://walledcitylahore.gop.pk/product/explore-the-lohari-gate/',
    time: '11:00 AM – 1:00 PM',
    meetingPoint: 'Fort Road, Food Street',
    price: 'Rs. 2,000',
    priceNote:
        'Official page says price includes refreshments and food tasting.',
    highlights: [
      'Gem Stone Market and Chowk Jandda metalwork',
      'Sheedy Pahalwan ka Akhara',
      'Neevi Masjid and historic havelis',
      'Rangeela Rickshaw ride',
    ],
  ),
  WclaTour(
    id: 'shalimar-ki-sair',
    title: 'Shalimar Ki Sair',
    description:
        'An experience at Shalimar Gardens, the Mughal garden built under '
        'Emperor Shah Jahan and known for its terraces and water features.',
    imageAsset: 'assets/tours/shalimar-ki-sair.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/book-tours/',
    highlights: [
      'The official WCLA tours listing includes Shalimar Ki Sair.',
      'The individual tour page was unavailable when this app content was '
          'checked; consult the official listing for current information.',
    ],
  ),
  WclaTour(
    id: 'nashta-tour-royal-trail',
    title: 'Nashta Tour on Royal Trail',
    description:
        'A culinary walk along the historic Royal Trail, ending with a '
        'traditional Lahori breakfast around Chowk Wazir Khan. WCLA lists '
        'the experience in its tours overview; check the official listing '
        'for current dates and availability.',
    imageAsset: 'assets/heritage/royal-trail.jpg',
    sourceUrl: 'https://walledcitylahore.gop.pk/tours/',
    highlights: [
      'A guided walk along the historic Royal Trail',
      'Traditional Lahori breakfast at Chowk Wazir Khan',
      'Current schedule and price are not listed in the overview',
    ],
  ),
  WclaTour(
    id: 'bhatti-chelsea-of-lahore',
    title: 'Bhatti – The Chelsea of Lahore',
    description:
        'A WCLA-listed guided heritage tour of Bhatti Gate and historic '
        'places in the Walled City. The official store currently marks this '
        'tour as out of stock; check the linked page for updated availability.',
    imageAsset: 'assets/tours/bhatti-chelsea.jpeg',
    sourceUrl:
        'https://walledcitylahore.gop.pk/book-tours/bhatti-the-chelsea-of-lahore/',
    bookingUrl:
        'https://walledcitylahore.gop.pk/product/bhatti-the-chelsea-of-lahore/',
    highlights: [
      'Bhatti Gate and historic Walled City landmarks',
      'Havelis, traditional lanes and cultural sites',
      'Brunch at Cooco’s Den, as listed by WCLA',
    ],
  ),
  WclaTour(
    id: 'fort-freight',
    title: 'Fort Freight',
    description:
        'This experience appears in WCLA’s official tour catalogue, but its '
        'details page contains an outdated date and conflicting tour copy. '
        'Check the official listing for current details; no schedule, price '
        'or availability is shown here.',
    imageAsset: 'assets/tours/fort-freight.jpeg',
    sourceUrl:
        'https://walledcitylahore.gop.pk/book-tours/fort-freight-lahore-fort/',
    highlights: [
      'Listed in WCLA’s official tours catalogue',
      'Current timing, price and availability were not verifiable',
    ],
  ),
  WclaTour(
    id: 'chandni-raatain',
    title: 'Chandni Raatain',
    description:
        'A moonlit heritage experience at Shalimar Gardens. The linked '
        'booking page currently lists Saturday evenings from 31 October 2026, '
        '7:00–9:30 PM, at Rs. 2,500 per person. Confirm the current date and '
        'ticket details on the official booking page before visiting.',
    imageAsset: 'assets/places/shalimar-garden.png',
    sourceUrl: 'https://walledcitylahore.gop.pk/product/chandni-raatain/',
    bookingUrl: 'https://chandniraatain.com/product/chandni-raatain/',
    schedule: 'From 31 October 2026 · Saturdays',
    time: '7:00 PM – 9:30 PM',
    meetingPoint: 'Shalimar Gardens, Lahore',
    price: 'Rs. 2,500 per person',
    highlights: [
      'Moonlit visit to Shalimar Gardens',
      'Sawan Bhadon Pavilions and historic terraces',
      'Performances and live music as listed by the organizer',
    ],
  ),
];
