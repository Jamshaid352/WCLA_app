import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/wcla_tour.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class TourDetailsScreen extends StatelessWidget {
  const TourDetailsScreen({required this.tour, super.key});

  final WclaTour tour;

  Future<void> _openBookingPage(BuildContext context) async {
    final bookingUrl =
        tour.bookingUrl ?? 'https://walledcitylahore.gop.pk/book-tours/';
    if (tour.bookingUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'booking.noDedicatedLink',
              fallback:
                  'No dedicated booking link was available. Opening the official WCLA tours listing.',
            ),
          ),
        ),
      );
    }

    try {
      final opened = await launchInAppBrowser(
        context,
        Uri.parse(bookingUrl),
        title: tour.title,
      );
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'booking.openError',
                fallback: 'Could not open the WCLA booking page.',
              ),
            ),
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'booking.openError',
                fallback: 'Could not open the WCLA booking page.',
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final title = localizations.content('tour', tour.id, 'title', tour.title);
    final description = localizations.content(
      'tour',
      tour.id,
      'description',
      tour.description,
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('tours.details', fallback: 'Tour details')),
      ),
      body: ListView(
        key: ValueKey('tour-details-list-${tour.id}'),
        padding: EdgeInsets.zero,
        children: [
          AspectRatio(
            aspectRatio: 1.55,
            child: WclaAssetImage(
              tour.imageAsset,
              fit: BoxFit.cover,
              semanticLabel: title,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 20, 21, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  key: ValueKey('tour-title-${tour.id}'),
                  title,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontFamily: 'serif',
                    fontSize: 29,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF5D4B40),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
                if (tour.schedule != null ||
                    tour.time != null ||
                    tour.meetingPoint != null ||
                    tour.price != null) ...[
                  const SizedBox(height: 19),
                  _TourFacts(tour: tour),
                ],
                const SizedBox(height: 22),
                Text(
                  context.tr('tours.highlights', fallback: 'Tour highlights'),
                  style: TextStyle(
                    color: AppColors.ink,
                    fontFamily: 'serif',
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                for (final highlight in tour.highlights)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.arrow_right_rounded,
                          color: AppColors.copper,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            highlight,
                            style: const TextStyle(
                              color: Color(0xFF5D4B40),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 9),
                Text(
                  key: ValueKey('tour-booking-notice-${tour.id}'),
                  tour.bookingUrl == null
                      ? context.tr(
                        'tours.noBookingNotice',
                        fallback:
                            'A dedicated booking page was not available on the official listing when checked. No booking has been made.',
                      )
                      : context.tr(
                        'tours.bookingNotice',
                        fallback:
                            'Tour information is from the official WCLA listing. Details may change; confirm current price, timing and availability with WCLA. No booking has been made.',
                      ),
                  style: const TextStyle(
                    color: Color(0xFF88776B),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
        child: FilledButton.icon(
          key: ValueKey('book-tour-${tour.id}'),
          onPressed: () => _openBookingPage(context),
          icon: const Icon(Icons.arrow_forward_rounded),
          label: Text(
            context.tr('tours.bookNow', fallback: 'Continue to Booking'),
          ),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.brown,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}

class _TourFacts extends StatelessWidget {
  const _TourFacts({required this.tour});

  final WclaTour tour;

  @override
  Widget build(BuildContext context) {
    final facts = <(IconData, String, String)>[
      if (tour.schedule case final schedule?)
        (Icons.event_outlined, 'tours.schedule', schedule),
      if (tour.time case final time?) (Icons.access_time, 'tours.time', time),
      if (tour.meetingPoint case final meetingPoint?)
        (Icons.location_on_outlined, 'tours.meetingPoint', meetingPoint),
      if (tour.price case final price?)
        (Icons.payments_outlined, 'tours.price', price),
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF8),
        border: Border.all(color: const Color(0xFFEEDFCF)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          for (var index = 0; index < facts.length; index++) ...[
            if (index > 0) const Divider(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(facts[index].$1, color: AppColors.copper, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr(
                          facts[index].$2,
                          fallback: switch (facts[index].$2) {
                            'tours.schedule' => 'Schedule',
                            'tours.time' => 'Time',
                            'tours.meetingPoint' => 'Meeting point',
                            _ => 'Price',
                          },
                        ),
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        facts[index].$3,
                        style: const TextStyle(
                          color: Color(0xFF5D4B40),
                          fontSize: 14,
                        ),
                      ),
                      if (facts[index].$2 == 'tours.price' &&
                          tour.priceNote != null) ...[
                        const SizedBox(height: 3),
                        Text(
                          tour.priceNote!,
                          style: const TextStyle(
                            color: Color(0xFF88776B),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
