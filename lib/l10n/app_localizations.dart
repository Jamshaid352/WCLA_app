import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../state/app_content_store.dart';

class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  bool get isUrdu => locale.languageCode == 'ur';

  String text(String key, {String? fallback, String? override}) {
    if (override != null) return override;
    final value = isUrdu ? _urdu[key] : null;
    return value ?? fallback ?? key;
  }

  String content(String kind, String id, String field, String fallback) {
    return text('$kind.$id.$field', fallback: fallback);
  }

  static AppLocalizations of(BuildContext context) {
    final value = Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(value != null, 'AppLocalizations are missing from the widget tree.');
    return value!;
  }

  static const delegate = _AppLocalizationsDelegate();

  static const _urdu = <String, String>{
    'nav.home': 'مرکزی صفحہ',
    'nav.heritage': 'ورثہ',
    'nav.events': 'تقریبات',
    'nav.tours': 'دورے',
    'nav.more': 'مزید',
    'search.title': 'تلاش',
    'search.hint': 'مقامات، دوروں یا تقریبات تلاش کریں',
    'search.all': 'سب',
    'search.places': 'مقامات',
    'search.tours': 'دورے',
    'search.events': 'تقریبات',
    'search.start': 'تلاش شروع کرنے کے لیے کچھ لکھیں',
    'search.empty.title': 'کوئی نتائج نہیں ملے',
    'search.empty.body': 'مختلف الفاظ سے دوبارہ تلاش کریں۔',
    'search.loading': 'تلاش جاری ہے…',
    'search.resultCount': 'نتائج',
    'favorites.title': 'پسندیدہ مقامات',
    'favorites.empty.title': 'ابھی کوئی پسندیدہ مقام محفوظ نہیں',
    'favorites.empty.body': 'مقامات پر دل کے نشان سے انہیں یہاں محفوظ کریں۔',
    'favorites.loadError': 'پسندیدہ مقامات لوڈ نہیں ہو سکے۔ دوبارہ کوشش کریں۔',
    'favorites.saveError': 'پسندیدہ مقام محفوظ نہیں ہو سکا۔ دوبارہ کوشش کریں۔',
    'favorites.removeTitle': 'محفوظ مقام ہٹائیں؟',
    'favorites.removeBody': 'یہ مقام آپ کی محفوظ فہرست سے ہٹا دیا جائے گا۔',
    'map.title': 'ورثے کا نقشہ',
    'map.loading': 'نقشہ لوڈ ہو رہا ہے…',
    'map.error': 'نقشے کے ٹائلز لوڈ نہیں ہو سکے۔ اپنا انٹرنیٹ کنکشن دیکھیں۔',
    'map.retry': 'دوبارہ کوشش کریں',
    'map.select': 'تفصیل دیکھنے کے لیے کسی نشان کو منتخب کریں۔',
    'map.openDirections': 'راستہ کھولیں',
    'map.attribution': 'نقشہ © OpenStreetMap contributors',
    'language.title': 'زبان منتخب کریں',
    'language.english': 'انگریزی',
    'language.urdu': 'اردو',
    'language.saved': 'زبان کی ترجیح محفوظ ہو گئی۔',
    'language.error': 'زبان کی ترجیح محفوظ نہیں ہو سکی۔',
    'more.title': 'مزید',
    'more.about': 'PWCA کے بارے میں',
    'more.projects': 'منصوبے',
    'more.gallery': 'تصاویر',
    'more.virtualTours': 'ورچوئل ٹور',
    'more.publications': 'اشاعتیں',
    'more.transport': 'سیاحتی ٹرانسپورٹ',
    'more.shop': 'دکان اور بکنگ',
    'more.rates': 'فوٹوگرافی اور فلم بندی کے نرخ',
    'more.volunteer': 'رضاکار بنیں',
    'more.contact': 'رابطہ',
    'more.website': 'شہر دریافت کریں',
    'more.favorites': 'پسندیدہ مقامات',
    'more.map': 'ورثے کا نقشہ',
    'more.language': 'زبان',
    'more.admin': 'ایڈمن پینل',
    'more.description': 'WCLA کی معلومات، سہولیات اور ورثے کے وسائل دیکھیں۔',
    'more.aboutDescription': 'اتھارٹی اور اس کے ورثے کے مشن کے بارے میں جانیں۔',
    'more.projectsDescription': 'بحالی، بنیادی ڈھانچہ، دورے اور تحقیق۔',
    'more.galleryDescription': 'WCLA کے تصویری مجموعے۔',
    'more.virtualToursDescription': 'سرکاری رائل ٹریل ورچوئل ٹور دیکھیں۔',
    'more.publicationsDescription': 'کتابیں، بروشر، تحقیقی مضامین اور نقشے۔',
    'more.transportDescription': 'سرکاری کوسٹر، ہائی ایس اور رکشہ سہولیات۔',
    'more.shopDescription':
        'سرکاری دکان، دوروں، شوٹنگ نرخوں اور تقریبات کا کیلنڈر۔',
    'more.ratesDescription': 'WCLA کے مقامات پر شوٹنگ کے شائع شدہ نرخ۔',
    'more.volunteerDescription': 'WCLA پروگراموں میں تعاون کرنے کا طریقہ۔',
    'more.contactDescription': 'سرکاری عوامی معلومات کے رابطے۔',
    'more.favoritesDescription': 'آپ کے فون میں محفوظ کردہ ورثے کے مقامات۔',
    'more.mapDescription': 'ورثے کے مقامات اور راستے دیکھیں۔',
    'more.languageDescription': 'انگریزی یا اردو منتخب کریں۔',
    'more.adminDescription': 'ایپ کا مواد منظم کرنے کے لیے ایڈمن سائن اِن کریں۔',
    'more.websiteDescription': 'مزید ورثہ اور ثقافتی تجربات دیکھیں۔',
    'drawer.heritage': 'ورثے کے مقامات',
    'drawer.about': 'PWCA کے بارے میں',
    'drawer.contact': 'رابطہ',
    'drawer.aboutMessage': 'PWCA کی معلومات',
    'drawer.contactMessage': 'رابطے کی معلومات',
    'notifications.title': 'مقامی یاددہانیاں',
    'notifications.description':
        'منتخب کریں کہ WCLA کی تقریبات کی یاددہانیاں اس آلے پر دکھائی جا سکتی ہیں یا نہیں۔ آپ کی ترجیح صرف اسی آلے پر محفوظ ہوگی۔',
    'notifications.chandniReminder': 'چاندنی راتیں کی یاددہانی',
    'notifications.dailyTip': 'روزانہ ورثے کی بات',
    'notifications.dailyTipSchedule': 'روزانہ صبح 10 بجے (لاہور کا وقت)',
    'notifications.schedule': 'ہفتہ، شام 6 بجے (لاہور کا وقت)',
    'notifications.permissionDenied':
        'یاددہانیاں فعال کرنے کے لیے آلے کی ترتیبات میں اطلاعات کی اجازت دیں۔',
    'notifications.error':
        'یاددہانی کی ترتیبات تبدیل نہیں ہو سکیں۔ دوبارہ کوشش کریں۔',
    'website.error': 'صفحہ نہیں کھل سکا۔ دوبارہ کوشش کریں۔',
    'shop.title': 'دکان اور بکنگ',
    'shop.description':
        'WCLA کی سرکاری دکان اور بکنگ صفحات کھولیں۔ شوٹنگ کے نرخ ایپ میں دیکھیں؛ مصنوعات اور دستیابی کی تصدیق سرکاری ویب سائٹ پر کریں۔ اس ایپ میں خریداری یا بکنگ مکمل نہیں ہوتی۔',
    'shop.onlineStore': 'WCLA کی سرکاری دکان',
    'shop.onlineStoreDescription':
        'WCLA کی مصنوعات اور موجودہ اختیارات دیکھیں۔ نرخ اور دستیابی سرکاری دکان پر برقرار رکھی جاتی ہے۔',
    'shop.tours': 'ورثے کے دوروں کی بکنگ',
    'shop.toursDescription':
        'WCLA کے دورے دیکھیں اور موجودہ معلومات کے لیے سرکاری بکنگ لنکس کھولیں۔',
    'shop.shootRates': 'شوٹنگ اور تقریبات کے نرخ',
    'shop.shootRatesDescription':
        'شائع شدہ نرخ دیکھیں اور موجودہ تفصیل کے لیے سرکاری بکنگ صفحہ کھولیں۔',
    'shop.eventsCalendar': 'سرکاری تقریبات کا کیلنڈر',
    'shop.eventsCalendarDescription':
        'موجودہ تاریخوں اور اعلانات کے لیے سرکاری کیلنڈر دیکھیں۔',
    'shop.openOfficialPage': 'تفصیل دیکھیں',
    'shop.openError': 'WCLA کا سرکاری صفحہ نہیں کھل سکا۔',
    'shootRates.title': 'شوٹنگ اور تقریبات کے نرخ',
    'shootRates.description':
        'WCLA مقامات پر برائیڈل، کمرشل اور نان کمرشل شوٹنگ کے شائع شدہ نرخ دیکھیں۔',
    'shootRates.notice':
        'نرخ اور دستیابی تبدیل ہو سکتے ہیں۔ بکنگ سے پہلے WCLA سے موجودہ تفصیل کی تصدیق کریں۔',
    'shootRates.bridal': 'برائیڈل',
    'shootRates.commercial': 'کمرشل',
    'shootRates.nonCommercial': 'نان کمرشل',
    'shootRates.bookNow': 'سرکاری بکنگ دیکھیں',
    'shootRates.allOfficialRates': 'تمام سرکاری نرخ دیکھیں',
    'shootRates.openError': 'WCLA کا سرکاری صفحہ نہیں کھل سکا۔',
    'language.description': 'منتخب زبان معاون ایپ اسکرینز پر لاگو ہوگی۔',
    'common.retry': 'دوبارہ کوشش کریں',
    'common.cancel': 'منسوخ کریں',
    'common.directions': 'راستہ',
    'common.share': 'شیئر کریں',
    'common.savePlace': 'مقام محفوظ کریں',
    'common.saved': 'محفوظ',
    'common.removeSaved': 'پسندیدہ فہرست سے ہٹائیں',
    'common.viewDetails': 'تفصیل دیکھیں',
    'common.loading': 'لوڈ ہو رہا ہے…',
    'common.error': 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔',
    'common.moreInfo': 'مزید معلومات',
    'share.error': 'اس مقام کو شیئر نہیں کیا جا سکا۔',
    'map.directionsError': 'راستہ نہیں کھل سکا۔',
    'places.source':
        'ورثے کی معلومات اور تصاویر پنجاب والڈ سٹیز اینڈ ہیریٹیج ایریاز اتھارٹی کی ہیں۔',
    'places.title': 'لاہور میں دیکھنے کی جگہیں',
    'places.location': 'مقام اور پتہ',
    'places.visiting': 'معلوماتِ سیاحت',
    'places.details': 'ورثے کا مقام',
    'contact.title': 'رابطہ کریں',
    'contact.pio': 'پبلک انفارمیشن آفیسر',
    'contact.authority': 'پنجاب والڈ سٹیز اینڈ ہیریٹیج ایریاز اتھارٹی',
    'contact.address': 'دفتر کا پتہ',
    'contact.phone': 'دفتر کا فون',
    'contact.email': 'ای میل',
    'contact.source': 'رابطے کی معلومات سرکاری PWCA صفحے سے لی گئی ہیں۔',
    'contact.openError': 'رابطے کی ایپ نہیں کھل سکی۔',
    'contact.getInTouch': 'رابطہ کریں',
    'contact.officialPage': 'مزید رابطہ معلومات',
    'about.openError': 'WCLA کا سرکاری صفحہ نہیں کھل سکا۔',
    'about.readMore': 'مزید پڑھیں',
    'projects.title': 'WCLA منصوبے',
    'tours.title': 'لاہور کے دورے',
    'tour.chandni-raatain.title': 'چاندنی راتیں',
    'tour.chandni-raatain.description':
        'شالامار باغات میں چاندنی رات کا ورثہ جاتی تجربہ۔ موجودہ تاریخ اور ٹکٹ کی تفصیل سرکاری بکنگ صفحے پر دیکھیں۔',
    'tours.details': 'دورے کی تفصیل',
    'tours.highlights': 'اہم مقامات',
    'tours.schedule': 'شیڈول',
    'tours.time': 'وقت',
    'tours.meetingPoint': 'ملاقات کا مقام',
    'tours.price': 'قیمت',
    'tours.book': 'بکنگ جاری رکھیں',
    'tours.bookNow': 'بکنگ جاری رکھیں',
    'tours.noDedicatedPage':
        'مخصوص بکنگ لنک دستیاب نہیں تھا۔ سرکاری WCLA دوروں کی فہرست کھولی جا رہی ہے۔',
    'tours.description':
        'سرکاری WCLA فہرست کے رہنمائی میں ورثے کی سیر اور ثقافتی تجربات دریافت کریں۔ قیمت اور شیڈول صرف اسی وقت دکھائے گئے ہیں جب سرکاری طور پر شائع ہوں۔ تازہ معلومات کے لیے سرکاری صفحہ دیکھیں۔',
    'tours.bookingNotice':
        'دورے کی معلومات سرکاری WCLA فہرست سے لی گئی ہیں۔ تفصیلات تبدیل ہو سکتی ہیں؛ قیمت، وقت اور دستیابی کی تصدیق WCLA سے کریں۔ کوئی بکنگ نہیں کی گئی۔',
    'tours.noBookingNotice':
        'سرکاری فہرست میں مخصوص بکنگ صفحہ دستیاب نہیں تھا۔ کوئی بکنگ نہیں کی گئی۔',
    'events.title': 'WCLA تقریبات',
    'events.details': 'تقریب کی تفصیل',
    'events.venue': 'مقام',
    'events.view': 'تفصیل دیکھیں',
    'events.checkBooking': 'بکنگ کی معلومات دیکھیں',
    'events.description':
        'WCLA کی سرکاری گیلریوں میں درج تقریبات دیکھیں۔ تاریخیں صرف اس وقت دکھائی جاتی ہیں جب شائع ہوں؛ پرانی تقریبات کو آئندہ تقریبات کے طور پر نہیں دکھایا جاتا۔',
    'events.archivedNotice':
        'سرکاری گیلری میں تصدیق شدہ آئندہ تاریخ یا دستیابی درج نہیں۔ کوئی بکنگ نہیں کی گئی۔',
    'events.bookingNotice':
        'بکنگ کا کوئی لنک درج نہیں تھا۔ تازہ معلومات کے لیے WCLA کا سرکاری صفحہ کھولیں۔',
    'events.openError': 'WCLA کا تقریب والا صفحہ نہیں کھل سکا۔',
    'events.liveCalendar': 'موجودہ تقریبات کا کیلنڈر دیکھیں',
    'events.schedule': 'شیڈول',
    'events.time': 'وقت',
    'events.price': 'قیمت',
    'events.currentNotice':
        'شیڈول اور دستیابی تبدیل ہو سکتی ہے۔ آنے سے پہلے سرکاری بکنگ صفحے پر تازہ تفصیل کی تصدیق کریں۔ کوئی بکنگ نہیں کی گئی۔',
    'booking.openError': 'WCLA کا بکنگ صفحہ نہیں کھل سکا۔',
    'booking.noDedicatedLink':
        'مخصوص بکنگ لنک دستیاب نہیں تھا۔ سرکاری دوروں کی فہرست کھولی جا رہی ہے۔',
    'gallery.title': 'WCLA تصاویر',
    'gallery.zoom': 'بڑا کریں',
    'gallery.resetZoom': 'زوم واپس کریں',
    'virtualTours.title': 'ورچوئل ٹور',
    'virtualTours.openRoyalTrail': 'شاہی گزرگاہ دریافت کریں',
    'about.title': 'PWCA کے بارے میں',
    'about.description':
        'فصیل بند شہر لاہور تاریخی بازاروں، عالمی ورثے کے مقامات، یادگاروں، روایتی بازاروں، حویلیوں اور عجائب گھروں کا ایک زندہ ثقافتی مرکز ہے۔ پنجاب والڈ سٹیز اینڈ ہیریٹیج ایریاز اتھارٹی (PWCA) حکومتِ پنجاب کا خودمختار ادارہ ہے، جو 2012ء میں فصیل بند شہر اور ورثے کے علاقوں کے تحفظ، بحالی اور انتظام کے لیے قائم کیا گیا۔',
    'about.historyTitle': 'تاریخی پس منظر',
    'about.history':
        'حکومتِ پنجاب اور عالمی بینک نے 2006ء میں سسٹین ایبل ڈیولپمنٹ آف والڈ سٹی لاہور منصوبہ شروع کیا۔ آغا خان ٹرسٹ فار کلچر 2007ء میں منصوبے کے نفاذ اور تکنیکی معاونت کے لیے شامل ہوا۔ پنجاب والڈ سٹی اتھارٹی ایکٹ 18 اپریل 2012ء کو گزٹ میں شائع ہوا اور اسی سال اتھارٹی قائم ہوئی۔',
    'about.objectivesTitle': 'ادارے کا دائرۂ کار',
    'about.objectivesIntro':
        'PWCA تاریخی علاقوں کے ورثے کے تحفظ کو وہاں کے رہائشیوں اور کاروبار کی فلاح کے ساتھ جوڑتا ہے۔',
    'about.objectiveHeritage':
        'پنجاب کے فصیل بند شہروں کے مادی اور غیر مادی ورثے کا تحفظ۔',
    'about.objectiveCommunity':
        'تاریخی آبادیوں میں رہائشیوں کے معیارِ زندگی اور پائیدار سرگرمیوں کی معاونت۔',
    'about.objectiveTourism':
        'سیاحت کو فروغ دینا اور فصیل بند شہر کے منفرد ثقافتی ورثے کو اجاگر کرنا۔',
    'publications.title': 'اشاعتیں',
    'transport.title': 'سیاحتی ٹرانسپورٹ',
    'transport.description':
        'سرکاری WCLA ویب سائٹ پر درج ٹرانسپورٹ اور نرخ۔ سفر کا انتظام کرنے سے پہلے موجودہ نرخ اور دستیابی کی تصدیق کریں۔',
    'transport.details': 'تفصیل اور بکنگ',
    'transport.office': 'دفتر کا پتہ',
    'transport.listedPrice': 'درج شدہ قیمت',
    'transport.startingPoint': 'روانگی کا مقام',
    'transport.openError': 'سرکاری ٹرانسپورٹ کی تفصیل نہیں کھل سکی۔',
    'transport.duration': 'دورانیہ',
    'transport.capacity': 'گنجائش',
    'publication.books': 'کتابیں',
    'publication.booksDescription':
        'لاہور کے تاریخی مقامات اور ورثے پر کتابیں۔',
    'publication.brochures': 'بروشر',
    'publication.brochuresDescription': 'WCLA کے بروشر اور سیاحوں کے لیے مواد۔',
    'publication.research': 'تحقیقی مضامین',
    'publication.researchDescription':
        'تاریخی عمارتوں، بحالی اور لاہور پر تحقیق۔',
    'publication.maps': 'نقشے',
    'publication.mapsDescription': 'لاہور کے ورثے اور تاریخی علاقوں کے نقشے۔',
    'gallery.description':
        'WCLA کے سرکاری مجموعوں کی تصاویر دیکھیں۔ تصویری گرڈ کھولنے کے لیے کسی مجموعے پر دبائیں۔',
    'virtualTours.description':
        'ایک متعامل 360° ورثہ جاتی تجربے کے ذریعے شاہی گزرگاہ دریافت کریں۔',
    'virtualTours.openError': 'سرکاری ورچوئل ٹور نہیں کھل سکا۔',
    'virtualTours.source':
        'یہ متعامل تجربہ WCLA فراہم کرتا ہے۔ ماخذ: walledcitylahore.gop.pk/virtual-tours/.',
    'virtualTours.royalTrail': 'شاہی گزرگاہ',
    'projects.gallery': 'منصوبے کی تصاویر',
    'projects.details': 'منصوبے کی تفصیل',
    'projects.readMore': 'مزید تفصیل دیکھیں',
    'projects.source':
        'منصوبے کی معلومات اور تصاویر پنجاب والڈ سٹیز اینڈ ہیریٹیج ایریاز اتھارٹی کی ہیں۔',
    'projects.openError': 'WCLA کی ویب سائٹ نہیں کھل سکی۔',
    'project.conservation.title': 'بحالی',
    'project.conservation.description':
        'WCLA لاہور کی تاریخی عمارتوں اور فنِ تعمیر کی تفصیلات کو دستاویزی شکل دیتا اور محفوظ کرتا ہے۔ اس کے منصوبوں میں لاہور قلعے اور فصیل بند شہر کی یادگاریں شامل ہیں۔',
    'project.infrastructure.title': 'بنیادی ڈھانچہ',
    'project.infrastructure.description':
        'WCLA کا بنیادی ڈھانچے کا پروگرام تاریخی گلیوں اور عوامی جگہوں کو بہتر بناتا اور فصیل بند شہر میں رسائی کی معاونت کرتا ہے۔',
    'project.tours-events.title': 'دورے اور تقریبات',
    'project.tours-events.description':
        'WCLA رہنمائی والے دوروں اور ثقافتی تقریبات کے ذریعے زائرین کو لاہور کے لوگوں، روایات اور تاریخی مقامات سے متعارف کراتا ہے۔',
    'project.research-publications.title': 'تحقیق اور اشاعتیں',
    'project.research-publications.description':
        'WCLA لاہور کی تاریخی عمارتوں، شہری ترقی اور بحالی کو سمجھنے کے لیے کتابیں، بروشر، تحقیقی مضامین اور نقشے فراہم کرتا ہے۔',
    'app.search': 'تلاش',
    'app.notifications': 'اطلاعات',
    'app.openMenu': 'مینو کھولیں',
    'home.discover': 'اندرونِ لاہور دریافت کریں',
    'home.projects': 'ہمارے منصوبے',
    'home.whatToSee': 'لاہور میں دیکھنے کی جگہیں',
    'home.exploreNow': 'ابھی دریافت کریں',
    'home.viewAll': 'سب دیکھیں',
    'home.aboutProjects': 'ہمارے منصوبے',
    'home.about': 'ہمارے بارے میں',
    'home.viewAllPlaces': 'تمام مقامات دیکھیں',
    'home.aboutProjectsMessage': 'WCLA کے منصوبے اور اقدامات دیکھیں',
    'home.eyebrow': 'ہمارے ورثے کا تحفظ',
    'home.heroDescription': 'صدیوں کی تاریخ، فنِ تعمیر اور ثقافت دریافت کریں۔',
    'home.events': 'ثقافتی تقریبات',
    'app.loading': 'لوڈ ہو رہا ہے…',
    'app.error': 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔',
    'place.lahore-fort.introduction':
        'شاہی قلعہ لاہور کی تاریخ کے مختلف ادوار کی تعمیرات پر مشتمل ہے۔',
    'place.lahore-fort.description':
        '1959ء کی کھدائی میں مسلم دور سے پہلے کی آبادی کے آثار ملے۔ شہنشاہ اکبر نے تقریباً 1566ء میں قلعہ پکی اینٹوں سے دوبارہ تعمیر کیا۔ بعد کے مغل حکمرانوں نے جہانگیری محل، شیش محل، دیوانِ عام اور عالمگیری دروازہ جیسی عمارتیں بنوائیں۔ 1981ء میں اسے یونیسکو عالمی ورثہ قرار دیا گیا۔',
    'place.lahore-fort.location': 'اندرونِ لاہور',
    'place.lahore-fort.title': 'لاہور قلعہ',
    'place.lahore-fort.subtitle': 'مغل دور کا تاریخی قلعہ',
    'place.shalimar-garden.introduction':
        'شالامار باغ 1641ء میں شہنشاہ شاہجہاں کے دور میں تعمیر ہوا اور مغل باغبانی کی نمایاں مثال ہے۔',
    'place.shalimar-garden.description':
        'باغ کی شمال جنوب ترتیب تین نیچے اترتی چھتوں پر مشتمل ہے: فرح بخش، فیض بخش اور حیات بخش۔ شاہی باغ میں محلات، حوض اور فوارے شامل تھے۔ شالامار باغ کو 1981ء میں یونیسکو عالمی ورثہ قرار دیا گیا۔',
    'place.shalimar-garden.title': 'شالامار باغ',
    'place.shalimar-garden.subtitle': 'مغل دور کے باغات اور آب رسانی',
    'place.shalimar-garden.location': 'لاہور',
    'place.walled-city.title': 'اندرونِ لاہور',
    'place.walled-city.introduction':
        'اندرونِ لاہور ایک تاریخی شہری علاقہ ہے جو یادگاروں، تنگ گلیوں، بازاروں اور قدیم آبادیوں کے لیے مشہور ہے۔',
    'place.walled-city.description':
        'WCLA کے مطابق لاہور کی تاریخ محمود غزنوی کی گیارہویں صدی کی فتح سے بھی پہلے کی ہے۔ مغل شہنشاہ اکبر نے آباد شہر کے گرد اینٹوں کی فصیل اور تیرہ دروازے تعمیر کرائے۔ آج بھی یہ علاقہ بازاروں، تاریخی گھروں اور روزمرہ زندگی سے جڑا ایک زندہ ورثہ ہے۔',
    'place.walled-city.subtitle': 'تاریخی محلے، دروازے اور زندہ گلیاں',
    'place.walled-city.location': 'وسطی لاہور',
    'place.shahdara-complex.title': 'شاہدرہ کمپلیکس',
    'place.shahdara-complex.introduction':
        'شاہدرہ دریائے راوی کے دائیں کنارے لاہور کے سامنے واقع ہے اور کبھی کابل و کشمیر سے آنے والوں کے لیے اہم راستہ تھا۔',
    'place.shahdara-complex.description':
        'یہ علاقہ شاہی باغات سے مغل مقبروں کے تاریخی منظرنامے میں تبدیل ہوا۔ اس کمپلیکس میں شہنشاہ جہانگیر، ملکہ نورجہاں اور ان کے بھائی آصف خان کے مقبرے شامل ہیں۔',
    'place.shahdara-complex.subtitle': 'دریائے راوی کے کنارے مغل مقبرے',
    'place.shahdara-complex.location': 'شاہدرہ، لاہور',
    'place.wazir-khan-mosque.title': 'مسجد وزیر خان',
    'place.wazir-khan-mosque.introduction':
        'یہ مسجد اس شاہی راستے پر واقع تھی جو مغل امرا شہر اور لاہور قلعے کے درمیان سفر کے لیے استعمال کرتے تھے۔',
    'place.wazir-khan-mosque.description':
        'اس کمپلیکس میں نماز کا ہال اور تین جانب حجرات سے گھرا صحن شامل ہے۔ صحن کے کونوں پر چار مینار ہیں۔ مسجد کا داخلی راستہ خطاطوں کے بازار سے ملتا ہے، جبکہ اندرونی اور بیرونی حصوں پر رنگین تزئین موجود ہے۔',
    'place.wazir-khan-mosque.subtitle': 'شاہی گزرگاہ کا تاریخی ورثہ',
    'place.wazir-khan-mosque.location': 'دہلی دروازہ، اندرونِ لاہور',
    'place.shahi-hammam.title': 'شاہی حمام',
    'place.shahi-hammam.introduction':
        'وزیر خان حمام کے نام سے بھی معروف یہ حمام شیخ علم الدین انصاری نے 1634ء میں دہلی دروازے کے قریب تعمیر کرایا۔',
    'place.shahi-hammam.description':
        'ایک منزلہ عمارت میں ترکی اور فارسی طرز کے اثرات ہیں اور سرد، گرم اور بھاپ والے حمام محفوظ ہیں۔ بحالی کے دوران تاریخی فریسکو اور عمارت کا زیرِ زمین حرارتی نظام دریافت ہوا۔ WCLA نے 2016ء میں کام مکمل کیا جسے یونیسکو ایوارڈ آف میرٹ ملا۔',
    'place.shahi-hammam.subtitle': 'مغل دور کا محفوظ عوامی حمام',
    'place.shahi-hammam.location': 'دہلی دروازہ، اندرونِ لاہور',
    'place.delhi-gate.title': 'دہلی دروازہ',
    'place.delhi-gate.introduction':
        'دہلی دروازہ فصیل بند شہر کے مشرق میں لاہور اور دہلی کے تاریخی راستے پر واقع ہے۔',
    'place.delhi-gate.description':
        'یہ شہر کے بڑے اور مصروف دروازوں میں سے ایک ہے۔ دروازے کے باہر لِنڈا بازار ہے اور وزیر خان مسجد بازار کے اندر تقریباً 200 میٹر کے فاصلے پر واقع ہے۔ قریب موجود شاہی حمام مغل دور کا محفوظ عوامی حمام ہے۔',
    'place.delhi-gate.subtitle': 'اندرونِ لاہور کا تاریخی دروازہ',
    'place.delhi-gate.location': 'اندرونِ لاہور کا مشرقی حصہ',
    'place.badshahi-mosque.title': 'بادشاہی مسجد',
    'place.badshahi-mosque.introduction':
        'مغل شہنشاہ اورنگزیب عالمگیر کے دور میں تعمیر ہونے والی بادشاہی مسجد لاہور قلعے کے سامنے واقع ہے۔',
    'place.badshahi-mosque.description':
        'تعمیر 1671ء میں شروع ہوئی اور 1673ء میں مظفر حسین، المعروف فدائی خان کوکا، کی نگرانی میں مکمل ہوئی۔ وسیع صحن اور عظیم الشان طرز مغل دارالحکومت میں اس کی اہمیت ظاہر کرتے ہیں۔ WCLA کے مطابق یہاں 60,000 نمازیوں کی گنجائش ہے۔',
    'place.badshahi-mosque.subtitle': '1673ء میں مکمل ہونے والی عظیم مسجد',
    'place.badshahi-mosque.location': 'فورٹ روڈ، لاہور',
    'place.hazuri-bagh.title': 'حضوری باغ',
    'place.hazuri-bagh.introduction':
        'حضوری باغ لاہور قلعے اور بادشاہی مسجد کے درمیان واقع ہے، جس کے وسط میں سنگِ مرمر کی بارہ دری ہے۔',
    'place.hazuri-bagh.description':
        'مہاراجہ رنجیت سنگھ نے 1818ء میں کوہِ نور ہیرے کی فتح کی یاد میں باغ کی تعمیر نو کرائی۔ مرکزی بارہ دری لاہور کی مغل عمارتوں سے حاصل کیے گئے سنگِ مرمر سے بنی اور رنجیت سنگھ اسے دربار کے لیے استعمال کرتے تھے۔',
    'heritage.title': 'لاہور کا ورثہ',
    'heritage.hero': 'تاریخ سے زندہ شہر',
    'heritage.heroSubtitle': 'فصیل بند شہر لاہور دریافت کریں',
    'heritage.introduction': 'تعارف',
    'heritage.introductionTitle': 'پرانے لاہور کا دل',
    'heritage.introductionBody':
        'اپنے تاریخی دروازوں کے اندر لاہور کا فصیل بند شہر یادگار فنِ تعمیر، مصروف بازاروں، بڑی حویلیوں اور محلوں کی گلیوں کو سمیٹے ہوئے ہے۔ یہ ایک زندہ جگہ ہے جہاں ورثہ اور روزمرہ زندگی ساتھ ساتھ ہیں۔',
    'heritage.overview': 'تاریخی جائزہ',
    'heritage.overviewTitle': 'ہر گلی میں صدیوں کی تاریخ',
    'heritage.overviewBody':
        'لاہور کی درست عمر معلوم نہیں۔ تاریخی روایات اسے محمود غزنوی کی گیارہویں صدی کی فتح سے کئی صدیاں پرانا بتاتی ہیں۔ بعد میں شہنشاہ اکبر نے آباد شہر کے گرد اونچی اینٹوں کی فصیل اور تیرہ دروازے تعمیر کرائے۔ آج پرانا شہر اپنی بل کھاتی گلیوں، فنِ تعمیر اور بازاروں کے لیے مشہور ہے۔',
    'heritage.discover': 'شہر دریافت کریں',
    'heritage.byInterest': 'دلچسپی کے لحاظ سے دیکھیں',
    'heritage.collectionHint':
        'مقامات اور کہانیاں دیکھنے کے لیے مجموعہ منتخب کریں۔',
    'heritage.placesToDiscover': 'مقامات دریافت کریں',
    'heritage.livingHeritage': 'زندہ ورثہ',
    'heritage.placesAndStories': 'مقامات اور کہانیاں',
    'heritage.openOfficial': 'مزید جانیں',
    'heritage.gates': 'دروازے',
    'heritage.source':
        'لاہور کی والڈ سٹی دریافت کرنے کے لیے ترتیب دی گئی ورثے کی کہانیاں۔',
    'heritageCategory.gates.title': 'تاریخی دروازے',
    'heritageCategory.gates.description':
        'اکبر کی اینٹوں کی فصیل میں بنے دروازوں کو دریافت کریں۔ ان کے نام آج بھی لاہور کے تاریخی محلوں اور بازاروں کی پہچان ہیں۔',
    'heritageCategory.monuments.title': 'تاریخی یادگاریں',
    'heritageCategory.monuments.description':
        'مغل اور بعد کے دور کی یادگاریں دیکھیں، جن میں سجاوٹی مساجد، باغات اور مشہور لاہور قلعہ شامل ہیں۔',
    'heritageCategory.bazaars.title': 'روایتی بازار',
    'heritageCategory.bazaars.description':
        'پرانے شہر کے دروازوں کو ملانے والی بازار کی گلیاں دیکھیں، جہاں مخصوص بازاروں میں پرانے ہنر اور تجارت جاری ہیں۔',
    'heritageCategory.havelis.title': 'حویلیاں',
    'heritageCategory.havelis.description':
        'پرانے لاہور کے بڑے صحن والے مکانات میں قدم رکھیں، جو مغل، سکھ اور بعد کے ادوار کے رہائشیوں کے زیرِ استعمال رہے۔',
    'heritageCategory.royal-trail.title': 'شاہی گزرگاہ',
    'heritageCategory.royal-trail.description':
        'تاریخی گلیوں اور یادگاروں سے گزرنے والے راستے پر چلیں اور WCLA کے رہنمائی والے تجربات دریافت کریں۔',
    'heritageCategory.streets.title': 'تاریخی گلیاں',
    'heritageCategory.streets.description':
        'اندرونِ لاہور کی گلیوں، پرانے گھروں اور بازاروں میں گھومیں جو اسے ایک زندہ ورثے کا علاقہ بناتے ہیں۔',
    'heritagePlace.roshnai-gate.title': 'روشنائی دروازہ',
    'heritagePlace.delhi-gate.title': 'دہلی دروازہ',
    'heritagePlace.bhatti-gate.title': 'بھاتی دروازہ',
    'heritagePlace.lohri-gate.title': 'لوہاری دروازہ',
    'heritagePlace.akbari-gate.title': 'اکبری دروازہ',
    'heritagePlace.sheranwala-gate.title': 'شیرانوالہ دروازہ',
    'heritagePlace.kashmiri-gate.title': 'کشمیری دروازہ',
    'heritagePlace.mochi-gate.title': 'موچی دروازہ',
    'heritagePlace.shah-alam-gate.title': 'شاہ عالمی دروازہ',
    'heritagePlace.masti-gate.title': 'مستی دروازہ',
    'heritagePlace.zakki-gate.title': 'زکی دروازہ',
    'heritagePlace.taxali-gate.title': 'ٹیکسالی دروازہ',
    'heritagePlace.mori-darwaza.title': 'موری دروازہ',
    'heritagePlace.lahore-fort.title': 'لاہور قلعہ',
    'heritagePlace.badshahi-mosque.title': 'بادشاہی مسجد',
    'heritagePlace.wazir-khan-mosque.title': 'مسجد وزیر خان',
    'heritagePlace.shahi-hammam.title': 'شاہی حمام',
    'heritagePlace.hazuri-bagh.title': 'حضوری باغ',
    'heritagePlace.akbari-mandi.title': 'اکبری منڈی',
    'heritagePlace.azam-cloth-market.title': 'اعظم کلاتھ مارکیٹ',
    'heritagePlace.kasera-bazaar.title': 'کسیرہ بازار',
    'heritagePlace.kinaari-bazaar.title': 'کناری بازار',
    'heritagePlace.sarafa-bazaar.title': 'صرافہ بازار',
    'heritagePlace.haveli-dina-nath.title': 'حویلی دینا ناتھ',
    'heritagePlace.haveli-baij-nath.title': 'حویلی بیج ناتھ',
    'heritagePlace.haveli-nau-nihal-singh.title': 'حویلی نونہال سنگھ',
    'heritagePlace.mubarak-haveli.title': 'مبارک حویلی',
    'heritagePlace.haveli-khushal-singh.title': 'حویلی خوشحال سنگھ',
    'heritagePlace.royal-trail-walk.title': 'شاہی گزرگاہ',
    'heritagePlace.nashta-tour.title': 'شاہی گزرگاہ پر ناشتہ ٹور',
    'heritagePlace.chowk-wazir-khan.title': 'چوک وزیر خان',
    'heritagePlace.roshan-galliyan.title': 'روشن گلیاں اندرون دی',
    'heritagePlace.delhi-gate-street.title': 'دہلی دروازے کی گلیاں',
    'heritagePlace.bhatti-taxali-lanes.title': 'بھاتی اور ٹیکسالی کی گلیاں',
    'heritagePlace.food-street.title': 'فورٹ روڈ فوڈ سٹریٹ',
    'tour.wekh-androon-lahore.title': 'ویکھ اندرون لاہور',
    'tour.wekh-androon-lahore.description':
        'اندرونِ لاہور میں اختتامِ ہفتہ کی ثقافتی پیدل سیر، جس میں تاریخی گلیاں، یادگاریں، دستکاریاں، ثقافتی مظاہرے اور لاہوری ناشتہ شامل ہیں۔',
    'tour.history-by-night.title': 'رات کے وقت تاریخ',
    'tour.history-by-night.description':
        'لاہور کی روشن تاریخی یادگاروں کے درمیان شام کا ورثے کا تجربہ۔ سرکاری صفحے پر دو گھنٹے کا شام کا وقت درج ہے۔',
    'tour.hidden-places-lahore-fort.title': 'لاہور قلعے کے پوشیدہ مقامات',
    'tour.hidden-places-lahore-fort.description':
        'لاہور قلعے کے کم دیکھے گئے حصوں کی رہنمائی میں سیر، جس میں تاریخی دروازے، کمرے، آبی گزرگاہیں اور تصویری دیوار شامل ہیں۔',
    'tour.roshan-galliyan.title': 'روشن گلیاں',
    'tour.roshan-galliyan.description':
        'فصیل بند شہر کی رونق بھری گلیوں میں رات کی رہنمائی والی سیر، تاریخی مقامات، ثقافتی مظاہروں اور قوالی کے ساتھ۔',
    'tour.yatra.title': 'یاترا',
    'tour.yatra.description':
        'فصیل بند شہر کے سکھ ورثے پر مبنی رہنمائی والی سیر، جس میں جنم استھان اور تاریخی سمادھیاں شامل ہیں۔',
    'tour.museum-mystery.title': 'میوزیم مسٹری',
    'tour.museum-mystery.description':
        'لاہور کے عجائب گھروں اور ان کے مجموعوں، تاریخی نمائشوں اور شہر کے ماضی سے متعلق نوادرات دریافت کریں۔',
    'tour.tales-of-taxali.title': 'ٹیکسالی کے قصے',
    'tour.tales-of-taxali.description':
        'ٹیکسالی دروازے کے اطراف کی کہانیوں اور تاریخی مقامات کو حویلیوں، بازاروں اور ثقافتی مظاہرے کے ساتھ دریافت کریں۔',
    'tour.havelis-of-lahore.title': 'لاہور کی حویلیاں',
    'tour.havelis-of-lahore.description':
        'اندرونِ لاہور کی تاریخی حویلیوں، روایتی رہائش گاہوں، بازاروں اور عجائب گھر کی رہنمائی والی سیر۔',
    'tour.explore-lohari-gate.title': 'لوہاری دروازہ دریافت کریں',
    'tour.explore-lohari-gate.description':
        'لوہاری دروازے کے علاقے اور اس کے تاریخی بازاروں، فنِ تعمیر اور روایتی دستکاریوں کی رہنمائی والی سیر۔',
    'tour.shalimar-ki-sair.title': 'شالامار کی سیر',
    'tour.shalimar-ki-sair.description':
        'شاہجہاں کے دور میں تعمیر ہونے والے مغل شالامار باغ کی سیر، جو اپنی چھتوں اور آبی خصوصیات کے لیے مشہور ہے۔',
    'tour.nashta-tour-royal-trail.title': 'شاہی گزرگاہ پر ناشتہ ٹور',
    'tour.nashta-tour-royal-trail.description':
        'تاریخی شاہی گزرگاہ کی سیر، جس کا اختتام چوک وزیر خان کے قریب روایتی لاہوری ناشتے پر ہوتا ہے۔ موجودہ تاریخ اور دستیابی کی تصدیق سرکاری فہرست سے کریں۔',
    'event.dastan-goi.title': 'داستان گوئی',
    'event.dastan-goi.description':
        'WCLA کی داستان گوئی تقریب کی گیلری دیکھیں، جس میں روایتی قصہ گوئی کی پرفارمنس کی تصاویر شامل ہیں۔ یہ آرکائیو ہے، آئندہ تقریبات کا شیڈول نہیں۔',
    'event.drum-circle.title': 'ڈھول سرکل',
    'event.drum-circle.description':
        'WCLA کی گیلری میں شالامار باغ کے ڈھول سرکل کی تصاویر شامل ہیں۔ گیلری میں آئندہ تاریخ یا بکنگ لنک درج نہیں۔',
    'event.heer-goi.title': 'ہیر گوئی',
    'event.heer-goi.description':
        'پنجابی قصہ گوئی کی روایت کو خراج پیش کرنے والی ہیر گوئی کی تصاویر دیکھیں۔ گیلری میں آئندہ تاریخ یا ٹکٹ کی معلومات نہیں۔',
    'event.heritage-conference.title': 'ورثے کی کانفرنس',
    'event.heritage-conference.description':
        'WCLA کی ورثے کی کانفرنس کی گیلری میں ورثے پر مرکوز اجتماع کی تصاویر موجود ہیں۔ آئندہ اعلانات کے لیے سرکاری صفحہ دیکھیں۔',
    'event.jashn-shahi-guzargah.title': 'جشن شاہی گزرگاہ',
    'event.jashn-shahi-guzargah.description':
        'WCLA کے جشن شاہی گزرگاہ کے تصویری آرکائیو کو دیکھیں۔ دیکھی گئی گیلری میں آئندہ تاریخ یا دستیابی شائع نہیں۔',
    'event.khaba-ustad.title': 'کھابہ استاد',
    'event.khaba-ustad.description':
        'WCLA کی کھابہ استاد کیٹیگری میں ماضی کی تقریبات کی تصاویر شامل ہیں۔ سرکاری گیلری میں آئندہ شیڈول نہیں۔',
    'event.qawali-night.title': 'قوالی نائٹ',
    'event.qawali-night.description':
        'WCLA کی قوالی نائٹ تقریب کی تصاویر دیکھیں۔ دیکھی گئی گیلری میں آئندہ تاریخ، مقام یا بکنگ لنک درج نہیں۔',
    'event.photo-walk.title': 'فوٹو واک',
    'event.photo-walk.description':
        'WCLA نے 2012ء میں شاہی گزرگاہ پر فوٹوگرافی واک شروع کی اور اسے فوٹوگرافروں کے لیے سالانہ پروگرام قرار دیا ہے۔ گیلری میں آئندہ تاریخ درج نہیں۔',
    'event.book-launching.title': 'کتاب کی تقریبِ رونمائی',
    'event.book-launching.description':
        'WCLA کا صفحہ "فصیل بند شہر لاہور کی ثقافتی نقشہ سازی اور لاہوری شناخت" نامی کتاب کی رونمائی درج کرتا ہے، جو پرانے لاہور کے ورثے اور شناخت پر ہے۔',
    'event.chandni-raatain.title': 'چاندنی راتیں',
    'event.chandni-raatain.description':
        'شالامار باغات میں چاندنی رات کا تجربہ، ثقافتی پرفارمنس اور موسیقی کے ساتھ۔ موجودہ دستیابی کی تصدیق سرکاری بکنگ صفحے پر کریں۔',
    'event.lahore-lahore-hai.title': 'لاہور لاہور ہے',
    'event.lahore-lahore-hai.description':
        'WCLA کی لاہور لاہور ہے تقریب کی تصویری گیلری دیکھیں۔ یہ آرکائیو ہے اور اس میں آئندہ تاریخ درج نہیں۔',
    'event.sufi-night-tahseen-sakina.title': 'طاہین سکینہ کے ساتھ صوفی نائٹ',
    'event.tribute-sahir-ludhianvi.title': 'ساحر لدھیانوی کو خراجِ تحسین',
    'event.feel-the-beat-heritage.title': 'ورثے کی دھڑکن محسوس کریں',
    'place.hazuri-bagh.subtitle': 'لاہور کی عظیم تاریخی عمارتوں کے درمیان باغ',
    'place.hazuri-bagh.location': 'لاہور قلعہ اور بادشاہی مسجد کے درمیان',
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'en' || locale.languageCode == 'ur';

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(AppLocalizations(locale));

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension AppLocalizationsBuildContext on BuildContext {
  String tr(String key, {String? fallback}) {
    final localizations = AppLocalizations.of(this);
    final override = AppContentScope.maybeOf(this)?.textOverride(
      key,
      localizations.locale.languageCode,
    );
    return localizations.text(
      key,
      fallback: fallback,
      override: override,
    );
  }
}
