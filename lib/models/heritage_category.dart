class HeritagePlace {
  const HeritagePlace({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageAsset,
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String imageAsset;

  factory HeritagePlace.fromJson(Map<String, dynamic> json) => HeritagePlace(
    id: json['id'] as String,
    title: json['title'] as String,
    subtitle: json['subtitle'] as String,
    description: json['description'] as String,
    imageAsset: json['imageAsset'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'subtitle': subtitle,
    'description': description,
    'imageAsset': imageAsset,
  };
}

class HeritageCategory {
  const HeritageCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.places,
    this.officialUrl,
  });

  final String id;
  final String title;
  final String description;
  final String imageAsset;
  final List<HeritagePlace> places;
  final String? officialUrl;

  factory HeritageCategory.fromJson(Map<String, dynamic> json) =>
      HeritageCategory(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        imageAsset: json['imageAsset'] as String,
        places:
            (json['places'] as List<dynamic>)
                .map(
                  (place) =>
                      HeritagePlace.fromJson(place as Map<String, dynamic>),
                )
                .toList(),
        officialUrl: json['officialUrl'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'imageAsset': imageAsset,
    'places': places.map((place) => place.toJson()).toList(),
    if (officialUrl != null) 'officialUrl': officialUrl,
  };
}

const heritageCategories = [
  HeritageCategory(
    id: 'gates',
    title: 'Historical Gates',
    description:
        'Discover the gateways that once pierced Akbar’s brick city wall. '
        'Their names still mark Lahore’s historic quarters and markets.',
    imageAsset: 'assets/heritage/gates.jpg',
    officialUrl: 'https://walledcitylahore.gop.pk/gates/',
    places: [
      HeritagePlace(
        id: 'bhatti-gate',
        title: 'Bhatti Gate',
        subtitle: 'A literary quarter with a lively food bazaar',
        description:
            'Named after the Bhatti community, this western quarter includes '
            'Hakiman Bazaar, Faqir Khana Museum and the former home of poet '
            'Allama Iqbal. WCLA also notes its traditional food culture and '
            'that the gate was rebuilt during British rule.',
        imageAsset: 'assets/places/gate-bhatti.jpg',
      ),
      HeritagePlace(
        id: 'roshnai-gate',
        title: 'Roshnai Gate',
        subtitle: 'The Gate of Lights',
        description:
            'Set between Lahore Fort and Badshahi Mosque, Roshnai Gate was a '
            'ceremonial entrance for royal visitors. WCLA identifies it as the '
            'only city gate that retains its original structure.',
        imageAsset: 'assets/places/gate-roshnai.jpg',
      ),
      HeritagePlace(
        id: 'lohri-gate',
        title: 'Lohari Gate',
        subtitle: 'A gate rebuilt in the nineteenth century',
        description:
            'Lahori Gate, also called Lohari Gate, takes its name from the '
            'city and its historic Lahori Mandi market. A plaque records its '
            'reconstruction in 1864; WCLA notes that it retained more of its '
            'earlier design than other British-era rebuilt gates.',
        imageAsset: 'assets/places/gate-lohari.jpg',
      ),
      HeritagePlace(
        id: 'delhi-gate',
        title: 'Delhi Gate',
        subtitle: 'The eastern route into the old city',
        description:
            'On the east side of the Walled City, Delhi Gate marked the old '
            'route between Lahore and Delhi. It is among the largest surviving '
            'gates; Wazir Khan Mosque and Shahi Hammam are nearby inside the '
            'bazaar.',
        imageAsset: 'assets/places/delhi-gate.jpg',
      ),
      HeritagePlace(
        id: 'sheranwala-gate',
        title: 'Sheranwala Gate',
        subtitle: 'The former Khizri Gate',
        description:
            'One of the northern gates, it was formerly called Khizri Gate. '
            'WCLA relates its present name to Maharaja Ranjit Singh keeping '
            'lions in cages beside the entrance. The lions and the gate’s '
            'original wooden shutters are no longer there.',
        imageAsset: 'assets/places/gate-sheranwala.jpg',
      ),
      HeritagePlace(
        id: 'kashmiri-gate',
        title: 'Kashmiri Gate',
        subtitle: 'The northern route toward Kashmir',
        description:
            'The gate faced the historic road to Kashmir. The present '
            'structure was rebuilt by the British in the late nineteenth '
            'century in a colonial style and now sits beside one of the '
            'Walled City’s busy commercial districts.',
        imageAsset: 'assets/places/gate-kashmiri.jpg',
      ),
      HeritagePlace(
        id: 'akbari-gate',
        title: 'Akbari Gate',
        subtitle: 'The gateway of Akbari Mandi',
        description:
            'Named after Emperor Akbar, this eastern gate is remembered '
            'alongside Akbari Mandi, Lahore’s major wholesale grain market. '
            'The original gate structure no longer survives.',
        imageAsset: 'assets/places/gate-akbari.jpg',
      ),
      HeritagePlace(
        id: 'mochi-gate',
        title: 'Mochi Gate',
        subtitle: 'A historic southern entrance',
        description:
            'WCLA records two explanations for the name: the Akbar-era guard '
            'Moti Ram, or the Urdu word “morchi” for a trench soldier. The '
            'gate structure no longer exists; Mochi Bagh, old markets and '
            'historic havelis mark the surrounding quarter.',
        imageAsset: 'assets/places/gate-mochi.jpg',
      ),
      HeritagePlace(
        id: 'shah-alam-gate',
        title: 'Shah-Alam Gate',
        subtitle: 'The Shah-Almi market quarter',
        description:
            'Named after Mughal prince Shah Alam Bahadur, the gate was also '
            'known as Bherwala Gate. It was burnt during the 1947 Partition '
            'riots and the road was later widened; only the gate’s name '
            'remains. Soneri Masjid and historic havelis are nearby.',
        imageAsset: 'assets/places/gate-shah-alam.jpg',
      ),
      HeritagePlace(
        id: 'masti-gate',
        title: 'Masti Gate',
        subtitle: 'Behind Lahore Fort',
        description:
            'Located east of the Walled City behind Lahore Fort, its name is '
            'associated either with the nearby mosque or with Masti Balouch, '
            'a gate guard. The original gate no longer exists; the quarter '
            'is known for its markets and food.',
        imageAsset: 'assets/places/gate-masti.jpg',
      ),
      HeritagePlace(
        id: 'zakki-gate',
        title: 'Zakki Gate (Yaki Gate)',
        subtitle: 'Named for the martyr saint Zakki',
        description:
            'WCLA recounts a local tradition that the saint Zakki was '
            'beheaded while defending the city from Tatars, with his head and '
            'body buried separately. The surrounding area includes havelis, '
            'temples and a school for blind students; the gate structure is '
            'no longer present.',
        imageAsset: 'assets/places/gate-zakki.jpg',
      ),
      HeritagePlace(
        id: 'taxali-gate',
        title: 'Taxali Gate',
        subtitle: 'The former Royal Mint entrance',
        description:
            'Named after the Taxal (royal mint) that once stood nearby, both '
            'the mint and gate are gone. The quarter remains known for Lahori '
            'breakfast, traditional musical instruments, footwear markets '
            'and links to Sufi poet Madhu Lal.',
        imageAsset: 'assets/places/gate-taxali.jpg',
      ),
      HeritagePlace(
        id: 'mori-darwaza',
        title: 'Mori Darwaza',
        subtitle: 'The smallest opening in the old city wall',
        description:
            'Mori, meaning “small opening,” was a narrow passage between '
            'Lohari and Bhatti Gates. It provided access after the twelve '
            'main gates closed at night and also served as an outlet for '
            'city refuse. Urdu Bazaar and other historic markets are nearby.',
        imageAsset: 'assets/places/gate-mori.jpg',
      ),
    ],
  ),
  HeritageCategory(
    id: 'monuments',
    title: 'Heritage Monuments',
    description:
        'Explore Mughal and later landmarks, from richly decorated mosques '
        'and gardens to the celebrated Lahore Fort.',
    imageAsset: 'assets/heritage/monuments.jpg',
    officialUrl: 'https://walledcitylahore.gop.pk/monuments/',
    places: [
      HeritagePlace(
        id: 'lahore-fort',
        title: 'Lahore Fort',
        subtitle: 'Shahi Qila',
        description:
            'Expanded under Emperor Akbar between 1556 and 1605, the fort '
            'carries architectural layers from successive rulers. Sheesh '
            'Mahal and Alamgiri Gate are among its best-known landmarks. '
            'UNESCO inscribed it as a World Heritage Site in 1981.',
        imageAsset: 'assets/places/lahore-fort.png',
      ),
      HeritagePlace(
        id: 'badshahi-mosque',
        title: 'Badshahi Mosque',
        subtitle: 'Completed in 1673',
        description:
            'Commissioned by Mughal emperor Aurangzeb and completed in 1673, '
            'the mosque stands opposite Lahore Fort. Its broad courtyard, '
            'minarets and richly decorated surfaces reflect its monumental '
            'Mughal design.',
        imageAsset: 'assets/places/badshahi-mosque.png',
      ),
      HeritagePlace(
        id: 'wazir-khan-mosque',
        title: 'Wazir Khan Mosque',
        subtitle: 'A landmark of the Royal Trail',
        description:
            'Located along the historic route toward Lahore Fort, the mosque '
            'is celebrated for its vivid tilework, painted interiors and '
            'courtyard complex.',
        imageAsset: 'assets/places/wazir-khan-mosque.jpg',
      ),
      HeritagePlace(
        id: 'shahi-hammam',
        title: 'Shahi Hammam',
        subtitle: 'The surviving Mughal public bath',
        description:
            'Built in 1634, this bath near Delhi Gate preserves the layout '
            'and painted decoration of a Mughal-era hammam. WCLA completed '
            'its major conservation work in 2016.',
        imageAsset: 'assets/places/shahi-hammam.jpg',
      ),
      HeritagePlace(
        id: 'hazuri-bagh',
        title: 'Hazuri Bagh',
        subtitle: 'A garden between the great landmarks',
        description:
            'Maharaja Ranjit Singh rebuilt the garden in 1818. Its central '
            'marble baradari recalls the layered history of the monuments '
            'around it.',
        imageAsset: 'assets/places/hazuri-bagh.jpg',
      ),
      HeritagePlace(
        id: 'ranjit-singh-samadhi',
        title: 'Ranjit Singh Samadhi',
        subtitle: 'The mausoleum of the Sikh ruler',
        description:
            'Near Lahore Fort and Badshahi Mosque, this mausoleum was begun '
            'after Maharaja Ranjit Singh’s death and completed in 1848. Its '
            'gilded domes and marble pavilion reflect Sikh-period design.',
        imageAsset: 'assets/places/ranjit-singh-samadhi.jpg',
      ),
      HeritagePlace(
        id: 'baoli-bagh',
        title: 'Baoli Bagh',
        subtitle: 'A historic well and garden',
        description:
            'Behind the Golden Mosque, this site preserves the memory of a '
            'historic stepwell associated with Guru Arjan and later Sikh '
            'rulers.',
        imageAsset: 'assets/places/baoli-bagh.jpg',
      ),
      HeritagePlace(
        id: 'chitta-gate',
        title: 'Chitta Gate',
        subtitle: 'An entrance beside Wazir Khan Mosque',
        description:
            'Located east of Wazir Khan Mosque, this arched entrance formed '
            'part of the mosque’s outer precinct and dates to the early '
            'seventeenth century.',
        imageAsset: 'assets/places/chitta-gate.jpg',
      ),
      HeritagePlace(
        id: 'dina-nath-well',
        title: 'Dina Nath Well',
        subtitle: 'A nineteenth-century public well',
        description:
            'Raja Dina Nath built this domed well opposite the white dome '
            'near Wazir Khan Mosque in 1851. Its inscription records the '
            'well’s public purpose.',
        imageAsset: 'assets/places/dina-nath-well.jpg',
      ),
      HeritagePlace(
        id: 'fakir-khana-museum',
        title: 'Fakir Khana Museum',
        subtitle: 'A family collection of Lahore history',
        description:
            'This Walled City museum preserves a large collection of art, '
            'relics and objects associated with the Mughal, Sikh and British '
            'periods and the Fakir family.',
        imageAsset: 'assets/places/fakir-khana-museum.jpg',
      ),
      HeritagePlace(
        id: 'wazir-khan-baradari',
        title: 'Wazir Khan Baradari',
        subtitle: 'A twelve-door Mughal pavilion',
        description:
            'Built in the 1630s in Wazir Khan’s garden, this two-storey '
            'pavilion is decorated with Mughal frescoes and is now part of '
            'the Punjab Public Library complex.',
        imageAsset: 'assets/places/wazir-khan-baradari.jpg',
      ),
      HeritagePlace(
        id: 'tomb-qutbuddin-aibak',
        title: 'Tomb of Qutbuddin Aibak',
        subtitle: 'The resting place of the Delhi Sultanate founder',
        description:
            'Qutbuddin Aibak, founder of the Delhi Sultanate, was buried near '
            'Anarkali Bazaar after his death in 1210. The tomb was rebuilt '
            'in its present form in the 1970s.',
        imageAsset: 'assets/places/tomb-qutbuddin-aibak.jpg',
      ),
      HeritagePlace(
        id: 'shalimar-gardens',
        title: 'Shalimar Gardens',
        subtitle: 'A Mughal garden complex from 1641',
        description:
            'Built for Emperor Shah Jahan, the gardens are arranged across '
            'three terraces with pavilions, canals and fountains. They are '
            'part of Lahore’s UNESCO World Heritage listing.',
        imageAsset: 'assets/places/shalimar-garden-detail.jpg',
      ),
      HeritagePlace(
        id: 'tomb-anarkali',
        title: 'Tomb of Anarkali',
        subtitle: 'An octagonal Mughal-era landmark',
        description:
            'This early Mughal mausoleum later served as a church and as the '
            'Punjab government record office. Its changing use reflects '
            'Lahore’s Mughal, Sikh and British history.',
        imageAsset: 'assets/places/tomb-anarkali.jpg',
      ),
      HeritagePlace(
        id: 'tomb-general-allard',
        title: 'Tomb of General Jean-François Allard',
        subtitle: 'A French general in the Sikh court',
        description:
            'General Allard served Maharaja Ranjit Singh and led the cavalry '
            'of the Fauj-i-Khas. He was buried in Lahore in 1839 beside his '
            'daughter’s tomb.',
        imageAsset: 'assets/places/tomb-general-allard.jpg',
      ),
      HeritagePlace(
        id: 'shahdara-complex',
        title: 'Shahdara Complex',
        subtitle: 'A group of Mughal-era monuments',
        description:
            'Situated in Shahdara Bagh on the Ravi’s western bank, this '
            'historic complex includes several important Mughal tombs and '
            'monuments.',
        imageAsset: 'assets/places/shahdara-complex.jpg',
      ),
      HeritagePlace(
        id: 'tomb-asif-khan',
        title: 'Tomb of Asif Khan',
        subtitle: 'A Mughal noble’s tomb at Shahdara',
        description:
            'Asif Khan, brother of Nur Jahan and father of Mumtaz Mahal, was '
            'buried near Jahangir’s tomb. The octagonal mausoleum is known '
            'for its red sandstone and domed form.',
        imageAsset: 'assets/places/tomb-asif-khan.png',
      ),
      HeritagePlace(
        id: 'tomb-jahangir',
        title: 'Tomb of Jahangir',
        subtitle: 'The Mughal emperor’s mausoleum',
        description:
            'Located in Shahdara, Jahangir’s tomb is set beyond the Akbari '
            'Sarai and surrounded by a historic garden. Red sandstone, '
            'marble inlay and four corner minarets define the complex.',
        imageAsset: 'assets/places/jahangir-tomb.jpg',
      ),
      HeritagePlace(
        id: 'tomb-noor-jahan',
        title: 'Tomb of Noor Jahan',
        subtitle: 'The empress’s sandstone mausoleum',
        description:
            'Nur Jahan’s red sandstone tomb stands in Shahdara Bagh near '
            'Jahangir’s mausoleum. Its garden setting and floral inlay '
            'preserve the memory of the influential Mughal empress.',
        imageAsset: 'assets/places/tomb-noor-jahan.jpg',
      ),
      HeritagePlace(
        id: 'akbari-sarai',
        title: 'Akbari Sarai',
        subtitle: 'A seventeenth-century travelers’ inn',
        description:
            'Built as an inn and caretaker complex near Jahangir’s tomb, '
            'the quadrangle contains 180 cells, a mosque and richly '
            'decorated gateways.',
        imageAsset: 'assets/places/akbari-sarai.jpg',
      ),
      HeritagePlace(
        id: 'sunehri-mosque',
        title: 'Sunehri Mosque',
        subtitle: 'The Golden Mosque of Kashmiri Bazaar',
        description:
            'Built in 1753, the mosque is named for its gilded domes. Shops '
            'beneath its raised platform remain part of the surrounding '
            'Kashmiri Bazaar.',
        imageAsset: 'assets/places/sunehri-mosque.jpg',
      ),
      HeritagePlace(
        id: 'mariam-zamani-mosque',
        title: 'Mariam Zamani Mosque',
        subtitle: 'A mosque built by Emperor Jahangir’s mother',
        description:
            'Built in 1614 near Masti Gate, this mosque combines early '
            'Mughal and Pathan architectural elements and is associated '
            'with Mariam Zamani, Emperor Jahangir’s mother.',
        imageAsset: 'assets/places/mariam-zamani-mosque.jpg',
      ),
      HeritagePlace(
        id: 'masjid-kharasian',
        title: 'Masjid Kharasian',
        subtitle: 'A small mosque dating to 1606',
        description:
            'Situated inside Lohari Gate, this mosque was built in the '
            'second year of Emperor Jahangir’s reign. Its original Persian '
            'inscription remains on the staircase.',
        imageAsset: 'assets/places/masjid-kharasian.jpg',
      ),
      HeritagePlace(
        id: 'niween-masjid',
        title: 'Niween Masjid',
        subtitle: 'A fifteenth-century mosque below street level',
        description:
            'Built around 1460 near Chowk Matti, this mosque is notable for '
            'its sunken prayer level and historic wells beneath the '
            'structure.',
        imageAsset: 'assets/places/niween-masjid.jpg',
      ),
    ],
  ),
  HeritageCategory(
    id: 'bazaars',
    title: 'Traditional Bazaars',
    description:
        'Explore Lahore’s varied markets, from historic Anarkali and Ichhra '
        'to well-known food and shopping districts across the city.',
    imageAsset: 'assets/heritage/bazaars.jpg',
    officialUrl: 'https://walledcitylahore.gop.pk/bazaars2/',
    places: [
      HeritagePlace(
        id: 'anarkali-bazaar',
        title: 'Anarkali Bazaar',
        subtitle: 'Old and new markets in a historic district',
        description:
            'Anarkali is divided into Old and New bazaars. The older section '
            'is known for traditional foods, while the newer lanes offer '
            'handicrafts, embroidery and specialist markets.',
        imageAsset: 'assets/places/bazaar-anarkali.jpg',
      ),
      HeritagePlace(
        id: 'liberty-market',
        title: 'Liberty Market',
        subtitle: 'Shopping, restaurants and food outlets',
        description:
            'A busy Lahore shopping district with clothing and retail shops, '
            'restaurants, food outlets and kiosks.',
        imageAsset: 'assets/places/bazaar-liberty.jpg',
      ),
      HeritagePlace(
        id: 'ichra-bazaar',
        title: 'Ichra Bazaar',
        subtitle: 'Traditional clothes and handicrafts',
        description:
            'Known for economical shopping, traditional and cultural dress, '
            'handicrafts from across Punjab and a wide furniture selection.',
        imageAsset: 'assets/places/bazaar-ichra.jpg',
      ),
      HeritagePlace(
        id: 'baghbanpura-bazaar',
        title: 'Baghbanpura Bazaar',
        subtitle: 'A historic market along Grand Trunk Road',
        description:
            'A lively historic marketplace in Baghbanpura, known for '
            'affordable shopping and its cultural atmosphere along the '
            'Grand Trunk Road.',
        imageAsset: 'assets/places/bazaar-baghbanpura.jpg',
      ),
      HeritagePlace(
        id: 'dharampura-bazaar',
        title: 'Dharampura Bazaar',
        subtitle: 'A well-known food market',
        description:
            'Also known as Mustafabad Bazaar, this food market is located on '
            'Allama Iqbal Road in Lahore.',
        imageAsset: 'assets/places/bazaar-dharampura.jpg',
      ),
      HeritagePlace(
        id: 'sadar-bazaar-lahore',
        title: 'Sadar Bazaar Lahore',
        subtitle: 'Clothing, textiles and everyday shopping',
        description:
            'Located in Lahore Cantt, Sadar Bazaar is a central marketplace '
            'with textiles, clothing, shoes, household goods and food stalls.',
        imageAsset: 'assets/places/bazaar-sadar.jpg',
      ),
      HeritagePlace(
        id: 'mm-alam-road',
        title: 'M.M. Alam Road',
        subtitle: 'Restaurants, boutiques and shopping',
        description:
            'This Gulberg road is a popular destination for restaurants, '
            'fashion boutiques, shops and a lively evening atmosphere.',
        imageAsset: 'assets/places/bazaar-mm-alam.jpg',
      ),
    ],
  ),
  HeritageCategory(
    id: 'havelis',
    title: 'Havelis',
    description:
        'Step into the grand courtyard houses of old Lahore, shaped by '
        'Mughal, Sikh and later residents and still woven into everyday life.',
    imageAsset: 'assets/heritage/havelis.jpg',
    officialUrl: 'https://walledcitylahore.gop.pk/havelis/',
    places: [
      HeritagePlace(
        id: 'haveli-dina-nath',
        title: 'Haveli Dina Nath',
        subtitle: 'A courtyard house in the Delhi Gate quarter',
        description:
            'Named after Raja Dina Nath, a prominent administrator at the '
            'Sikh court, the haveli is noted for its traditional layout, '
            'verandas and open courtyard.',
        imageAsset: 'assets/places/haveli-dina-nath.jpg',
      ),
      HeritagePlace(
        id: 'haveli-baij-nath',
        title: 'Haveli Baij Nath',
        subtitle: 'A historic residence near Pholon Wali Gali',
        description:
            'Located in the Delhi Gate quarter, this haveli was once used '
            'for wedding gatherings. Its rooms and courtyard have changed '
            'over time as families made the building their home.',
        imageAsset: 'assets/places/haveli-baij-nath.jpg',
      ),
      HeritagePlace(
        id: 'haveli-nau-nihal-singh',
        title: 'Haveli Nau Nihal Singh',
        subtitle: 'A richly ornamented Sikh-period haveli',
        description:
            'This large residence is known for its decorated halls, '
            'balconies and upper-level Shish Mahal. It now serves as '
            'Victoria Girls’ High School.',
        imageAsset: 'assets/places/haveli-nau-nihal.jpg',
      ),
      HeritagePlace(
        id: 'mubarak-haveli',
        title: 'Mubarak Haveli',
        subtitle: 'Stories of the Koh-i-Noor',
        description:
            'Situated in the Mochi Gate area, Mubarak Haveli is associated '
            'with the story of Shah Shuja and the Koh-i-Noor during the '
            'Sikh period.',
        imageAsset: 'assets/places/haveli-mubarak.jpg',
      ),
      HeritagePlace(
        id: 'haveli-khushal-singh',
        title: 'Haveli Khushal Singh',
        subtitle: 'Courtyards, halls and gardens',
        description:
            'Now used by Government Fatimah Jinnah College for Women, this '
            'haveli reflects Sikh-period architecture through its courtyards, '
            'arched halls and former zenana garden.',
        imageAsset: 'assets/places/haveli-khushal-singh.jpg',
      ),
    ],
  ),
  HeritageCategory(
    id: 'royal-trail',
    title: 'Royal Trail',
    description:
        'Trace the historic route through landmark streets and monuments, '
        'and discover WCLA’s guided experiences along the way.',
    imageAsset: 'assets/heritage/royal-trail.jpg',
    officialUrl: 'https://walledcitylahore.gop.pk/royal-trail/',
    places: [
      HeritagePlace(
        id: 'royal-trail-walk',
        title: 'The Royal Trail',
        subtitle: 'A historic walk through Androon Lahore',
        description:
            'The Royal Trail follows the old ceremonial route toward Lahore '
            'Fort, passing through the historic urban fabric of the Walled '
            'City.',
        imageAsset: 'assets/places/royal-trail.jpg',
      ),
      HeritagePlace(
        id: 'nashta-tour',
        title: 'Nashta Tour on Royal Trail',
        subtitle: 'A guided walk with a Lahori breakfast',
        description:
            'WCLA’s breakfast tour explores the Royal Trail and concludes '
            'with a traditional meal around Chowk Wazir Khan.',
        imageAsset: 'assets/places/nashta-tour.jpg',
      ),
      HeritagePlace(
        id: 'chowk-wazir-khan',
        title: 'Chowk Wazir Khan',
        subtitle: 'A gathering place on the trail',
        description:
            'This historic square by Wazir Khan Mosque is a focal point for '
            'the Royal Trail and WCLA’s guided breakfast experience.',
        imageAsset: 'assets/places/chowk-wazir-khan.jpg',
      ),
    ],
  ),
  HeritageCategory(
    id: 'streets',
    title: 'Historical Streets',
    description:
        'Wander through the close-knit lanes, old houses and market streets '
        'that make the Walled City a living heritage district.',
    imageAsset: 'assets/heritage/streets.jpg',
    officialUrl: 'https://walledcitylahore.gop.pk/walled-city/',
    places: [
      HeritagePlace(
        id: 'roshan-galliyan',
        title: 'Roshan Galiyan Androon Di',
        subtitle: 'Old Lahore after dark',
        description:
            'WCLA’s evening experience brings together the lanes of Androon '
            'Lahore, traditional performances, local hospitality and music.',
        imageAsset: 'assets/places/street-roshan-galiyan.jpg',
      ),
      HeritagePlace(
        id: 'delhi-gate-street',
        title: 'Delhi Gate Streets',
        subtitle: 'Historic lanes and busy bazaars',
        description:
            'The streets inside Delhi Gate connect historic buildings, '
            'neighbourhoods and markets, including the route to Wazir Khan '
            'Mosque and Shahi Hammam.',
        imageAsset: 'assets/places/street-delhi-gate.jpg',
      ),
      HeritagePlace(
        id: 'bhatti-taxali-lanes',
        title: 'Bhatti and Taxali Lanes',
        subtitle: 'A guided journey through two quarters',
        description:
            'WCLA’s Bhatti Meets Taxali tour explores the literary history '
            'of Bhatti Gate and the cultural life of the Taxali area.',
        imageAsset: 'assets/places/street-bhatti-taxali.jpg',
      ),
      HeritagePlace(
        id: 'food-street',
        title: 'Fort Road Food Street',
        subtitle: 'Traditional flavours beside the old city',
        description:
            'Near Roshnai Gate and the Lahore Fort precinct, Fort Road Food '
            'Street brings traditional Lahori food and historic city views '
            'together.',
        imageAsset: 'assets/places/street-food-road.jpg',
      ),
    ],
  ),
];
