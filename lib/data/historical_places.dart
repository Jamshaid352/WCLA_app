import '../models/historical_place.dart';

const historicalPlaces = [
  HistoricalPlace(
    id: 'lahore-fort',
    title: 'Lahore Fort',
    subtitle: 'A layered Mughal citadel',
    introduction:
        'Known locally as Shahi Qila, Lahore Fort contains architectural '
        'work from several periods of the city’s history.',
    description:
        'Archaeological excavations in 1959 found evidence of habitation '
        'before the Muslim period. Emperor Akbar rebuilt the fort in burnt '
        'brick around 1566, and later Mughal rulers added major structures '
        'including Jahangir’s Quadrangle, Sheesh Mahal, Diwan-e-Aam and '
        'Alamgiri Gate. The fort was inscribed as a UNESCO World Heritage '
        'Site in 1981.',
    location: 'Walled City of Lahore',
    address: 'Lahore Fort, Lahore, Punjab, Pakistan',
    mapQuery: 'Lahore Fort, Lahore, Pakistan',
    latitude: 31.5881898,
    longitude: 74.3149994,
    images: [
      'assets/places/lahore-fort.png',
      'assets/places/diwan-e-aam.jpg',
      'assets/places/diwan-e-khas.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/lahore-fort/',
  ),
  HistoricalPlace(
    id: 'shalimar-garden',
    title: 'Shalimar Garden',
    subtitle: 'A Mughal garden of terraces and water',
    introduction:
        'Built in 1641 under Emperor Shah Jahan, Shalimar Gardens are a '
        'celebrated example of Mughal landscape design.',
    description:
        'The garden’s north-south layout is arranged across three descending '
        'terraces: Farah Baksh, Faiz Baksh and Hayat Baksh. Pavilions, pools '
        'and fountains shaped the experience of the royal garden. Shalimar '
        'Gardens were designated a UNESCO World Heritage Site in 1981.',
    location: 'Lahore',
    address: 'Shalimar Gardens, Lahore, Punjab, Pakistan',
    mapQuery: 'Shalimar Gardens, Lahore, Pakistan',
    latitude: 31.5871289,
    longitude: 74.3821585,
    images: [
      'assets/places/shalimar-garden.png',
      'assets/places/shalimar-garden-detail.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/shalimar-garden/',
  ),
  HistoricalPlace(
    id: 'walled-city',
    title: 'Walled City of Lahore',
    subtitle: 'Historic quarters, gates and living streets',
    introduction:
        'The Walled City is a historic urban district known for its '
        'monuments, close-knit lanes, markets and long-standing communities.',
    description:
        'WCLA describes Lahore as a city whose history predates the early '
        'eleventh-century conquest by Mahmud of Ghazni. Emperor Akbar '
        'fortified the inhabited city with a brick wall and thirteen gates. '
        'The district remains a major marketplace and a living heritage '
        'area, with historic houses and landmarks woven into daily life.',
    location: 'Central Lahore',
    address: 'Walled City of Lahore, Lahore, Punjab, Pakistan',
    mapQuery: 'Walled City of Lahore, Pakistan',
    latitude: 31.5831841,
    longitude: 74.3184836,
    images: [
      'assets/heritage/walled-city.jpg',
      'assets/heritage/streets.jpg',
      'assets/heritage/bazaars.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/walled-city/',
  ),
  HistoricalPlace(
    id: 'shahdara-complex',
    title: 'Shahdara Complex',
    subtitle: 'A Mughal funerary landscape by the Ravi',
    introduction:
        'Shahdara lies on the right bank of the Ravi, opposite Lahore, and '
        'was once an important approach to the city from Kabul and Kashmir.',
    description:
        'The area developed from royal pleasure gardens into a landscape of '
        'Mughal tombs. The complex includes the tombs of Emperor Jahangir, '
        'his wife Noor Jahan and her brother Asif Khan. WCLA describes the '
        'monuments and gardens as a connected historic setting.',
    location: 'Shahdara, Lahore',
    address: 'Shahdara Complex, Shahdara, Lahore, Punjab, Pakistan',
    mapQuery: 'Shahdara Complex, Lahore, Pakistan',
    latitude: 31.6225752,
    longitude: 74.3031440,
    images: [
      'assets/places/shahdara-complex.jpg',
      'assets/places/jahangir-tomb.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/shahdara-complex/',
  ),
  HistoricalPlace(
    id: 'wazir-khan-mosque',
    title: 'Wazir Khan Mosque',
    subtitle: 'A richly decorated landmark on the Royal Trail',
    introduction:
        'The mosque stood on the historic route used by Mughal nobility '
        'travelling between the city and Lahore Fort.',
    description:
        'Its complex includes a prayer chamber and a courtyard surrounded '
        'on three sides by hujras. Four minarets mark the courtyard corners. '
        'The entrance intersects the Calligraphers Bazaar, while colourful '
        'architectural decoration covers the mosque’s interior and exterior.',
    location: 'Delhi Gate, Walled City of Lahore',
    address: 'Wazir Khan Mosque, Walled City of Lahore, Punjab, Pakistan',
    mapQuery: 'Wazir Khan Mosque, Lahore, Pakistan',
    latitude: 31.5832242,
    longitude: 74.3239647,
    images: [
      'assets/places/wazir-khan-mosque.jpg',
      'assets/heritage/royal-trail.jpg',
      'assets/heritage/monuments.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/wazir-khan-mosque/',
  ),
  HistoricalPlace(
    id: 'shahi-hammam',
    title: 'Shahi Hammam',
    subtitle: 'The surviving Mughal public bath',
    introduction:
        'Also known as Wazir Khan Hammam, this bath was built in 1634 by '
        'Sheikh Ilmuddin Ansari near Delhi Gate.',
    description:
        'The single-storey building combines Turkish and Persian influences '
        'and preserves separate bathing spaces for cold, hot and steam '
        'baths. During conservation, restoration teams uncovered historic '
        'frescoes and the building’s hypocaust heating system. WCLA completed '
        'the conservation in 2016; the work received a UNESCO Award of Merit.',
    location: 'Delhi Gate, Walled City of Lahore',
    address: 'Shahi Hammam, near Delhi Gate, Walled City of Lahore',
    mapQuery: 'Shahi Hammam, Delhi Gate, Lahore, Pakistan',
    latitude: 31.5820920,
    longitude: 74.3260101,
    images: [
      'assets/places/shahi-hammam.jpg',
      'assets/places/delhi-gate.jpg',
      'assets/heritage/streets.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/monuments/',
  ),
  HistoricalPlace(
    id: 'delhi-gate',
    title: 'Delhi Gate',
    subtitle: 'A historic eastern entrance to the Walled City',
    introduction:
        'Delhi Gate marks the eastern side of the Walled City on the '
        'historic route between Lahore and Delhi.',
    description:
        'It is one of the city’s largest and busiest gates. The gate opens '
        'toward the Landa Bazaar, and the Wazir Khan Mosque is about 200 '
        'metres inside the bazaar. The nearby Shahi Hammam is the only '
        'surviving public bath from the Mughal period described by WCLA.',
    location: 'Eastern Walled City of Lahore',
    address: 'Delhi Gate, Walled City of Lahore, Punjab, Pakistan',
    mapQuery: 'Delhi Gate, Walled City of Lahore, Pakistan',
    latitude: 31.5820660,
    longitude: 74.3263265,
    images: [
      'assets/places/delhi-gate.jpg',
      'assets/heritage/gates.jpg',
      'assets/heritage/streets.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/gates/',
  ),
  HistoricalPlace(
    id: 'badshahi-mosque',
    title: 'Badshahi Mosque',
    subtitle: 'A monumental mosque completed in 1673',
    introduction:
        'Built under Mughal emperor Aurangzeb Alamgir, Badshahi Mosque '
        'stands opposite Lahore Fort.',
    description:
        'Construction began in 1671 and was completed in 1673 under the '
        'supervision of Muzaffar Hussain, also known as Fidaie Khan Koka. '
        'The mosque’s vast courtyard and bold scale reflect its importance '
        'in the Mughal capital. WCLA notes that it can accommodate up to '
        '60,000 worshippers.',
    location: 'Fort Road, Lahore',
    address: 'Badshahi Mosque, opposite Lahore Fort, Lahore, Punjab, Pakistan',
    mapQuery: 'Badshahi Mosque, Lahore, Pakistan',
    latitude: 31.5881260,
    longitude: 74.3093528,
    images: [
      'assets/places/badshahi-mosque.png',
      'assets/places/hazuri-bagh.jpg',
      'assets/heritage/monuments.jpg',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/monuments/',
  ),
  HistoricalPlace(
    id: 'hazuri-bagh',
    title: 'Hazuri Bagh',
    subtitle: 'A garden between Lahore’s great monuments',
    introduction:
        'Hazuri Bagh sits between Lahore Fort and Badshahi Mosque, with a '
        'marble baradari at the centre of its garden.',
    description:
        'Maharaja Ranjit Singh reconstructed the garden in 1818 to '
        'commemorate the capture of the Koh-i-Noor diamond. The central '
        'baradari was built largely from marble taken from Mughal monuments '
        'in Lahore and was used by Ranjit Singh as a place to hold court.',
    location: 'Between Lahore Fort and Badshahi Mosque',
    address:
        'Hazuri Bagh, between Lahore Fort and Badshahi Mosque, Lahore, Pakistan',
    mapQuery: 'Hazuri Bagh, Lahore, Pakistan',
    latitude: 31.5883923,
    longitude: 74.3118128,
    images: [
      'assets/places/hazuri-bagh.jpg',
      'assets/places/badshahi-mosque.png',
      'assets/places/lahore-fort.png',
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/monuments/',
  ),
];
