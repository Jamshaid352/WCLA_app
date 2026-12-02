import 'package:flutter/material.dart';

import '../models/project_info.dart';

const projectCategories = [
  ProjectInfo(
    title: 'Conservation',
    icon: Icons.account_balance_outlined,
    accent: Color(0xFFF0CB87),
    image: 'assets/places/diwan-e-aam.jpg',
    description:
        'WCLA documents and conserves Lahore’s historic buildings and '
        'architectural details. Its conservation portfolio includes '
        'landmarks in Lahore Fort and the Walled City.',
    details: [
      'Lahore Fort conservation includes Diwan-e-Aam, Diwan-e-Khas and '
          'other historic structures.',
      'The Shahi Hammam conservation was completed in 2016 and received a '
          'UNESCO Award of Merit.',
      'The authority’s official conservation catalogue documents individual '
          'monuments and restoration work.',
    ],
    gallery: [
      ProjectPhoto(
        asset: 'assets/places/diwan-e-aam.jpg',
        caption: 'Diwan-e-Aam, Lahore Fort',
      ),
      ProjectPhoto(
        asset: 'assets/places/diwan-e-khas.jpg',
        caption: 'Diwan-e-Khas, Lahore Fort',
      ),
      ProjectPhoto(
        asset: 'assets/places/shahi-hammam.jpg',
        caption: 'Shahi Hammam',
      ),
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/conservation/',
  ),
  ProjectInfo(
    title: 'Infrastructure',
    icon: Icons.engineering_outlined,
    accent: Color(0xFFB7CFAB),
    image: 'assets/heritage/streets.jpg',
    description:
        'WCLA’s infrastructure programme improves historic streets and '
        'public spaces while supporting access through the Walled City. '
        'The authority publishes progress by project package.',
    details: [
      'Royal Trail Package 1 — Completed.',
      'Package 2, Chowk Kotwali to Masti Gate — Completed.',
      'Package 4, Kotwali to Kashmiri Bazaar — Ongoing.',
      'Bhatti Gate Project — Ongoing.',
    ],
    gallery: [
      ProjectPhoto(
        asset: 'assets/heritage/streets.jpg',
        caption: 'Historic streets of the Walled City',
      ),
      ProjectPhoto(
        asset: 'assets/places/delhi-gate.jpg',
        caption: 'Delhi Gate',
      ),
      ProjectPhoto(
        asset: 'assets/heritage/royal-trail.jpg',
        caption: 'The Royal Trail',
      ),
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/infrastructure/',
  ),
  ProjectInfo(
    title: 'Tours & Events',
    icon: Icons.event_available_outlined,
    accent: Color(0xFFE6B1A2),
    image: 'assets/projects/tours/yatra.jpg',
    description:
        'WCLA uses guided tours and cultural events to connect visitors '
        'with the people, traditions and historic places of Lahore. The '
        'official programme includes heritage, food, photography and '
        'religious-history experiences.',
    details: [
      'Yatra explores Sikh heritage sites with a guide.',
      'Bhatti Meets Taxali introduces the history and culture of two '
          'historic quarters.',
      'The Nashta Tour follows the Royal Trail and features a traditional '
          'Lahori breakfast.',
      'Roshan Galiyan Androon Di and Photography Walks highlight the city '
          'through evening culture and photography.',
    ],
    gallery: [
      ProjectPhoto(
        asset: 'assets/projects/tours/yatra.jpg',
        caption: 'Yatra heritage tour',
      ),
      ProjectPhoto(
        asset: 'assets/projects/tours/bhatti-taxali.jpg',
        caption: 'Bhatti Meets Taxali',
      ),
      ProjectPhoto(
        asset: 'assets/projects/tours/roshan-galiyan.jpg',
        caption: 'Roshan Galiyan Androon Di',
      ),
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/tours/',
  ),
  ProjectInfo(
    title: 'Research & Publications',
    icon: Icons.menu_book_outlined,
    accent: Color(0xFFC9C2E4),
    image: 'assets/projects/research/books.png',
    description:
        'WCLA shares reference material for learning about Lahore’s '
        'historic buildings, urban development and conservation. Its '
        'research and publication collection includes books, brochures, '
        'research papers and maps.',
    details: [
      'Books and brochures introduce Walled City landmarks and heritage '
          'projects.',
      'Research papers cover historic buildings, architecture and urban '
          'history.',
      'Maps help readers explore the historic city and its places.',
    ],
    gallery: [
      ProjectPhoto(
        asset: 'assets/projects/research/books.png',
        caption: 'WCLA books',
      ),
      ProjectPhoto(
        asset: 'assets/projects/research/brochures.png',
        caption: 'WCLA brochures',
      ),
      ProjectPhoto(
        asset: 'assets/projects/research/research-papers.png',
        caption: 'Research papers',
      ),
      ProjectPhoto(
        asset: 'assets/projects/research/maps.png',
        caption: 'Heritage maps',
      ),
    ],
    sourceUrl: 'https://walledcitylahore.gop.pk/research-publication/',
  ),
];
