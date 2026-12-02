import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/wcla_event.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../widgets/wcla_asset_image.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({required this.event, super.key});

  final WclaEvent event;

  Future<void> _openOfficialPage(
    BuildContext context, {
    required bool forBooking,
  }) async {
    if (forBooking && event.bookingUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'events.bookingNotice',
              fallback:
                  'No booking link was listed. Opening WCLA’s official event page to check for updates.',
            ),
          ),
        ),
      );
    }

    try {
      final url =
          forBooking ? event.bookingUrl ?? event.sourceUrl : event.sourceUrl;
      final opened = await launchInAppBrowser(
        context,
        Uri.parse(url),
        title: event.title,
      );
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'events.openError',
                fallback: 'Could not open the WCLA event page.',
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
                'events.openError',
                fallback: 'Could not open the WCLA event page.',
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
    final title = localizations.content(
      'event',
      event.id,
      'title',
      event.title,
    );
    final description = localizations.content(
      'event',
      event.id,
      'description',
      event.description,
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('events.details', fallback: 'Event details')),
      ),
      body: ListView(
        key: ValueKey('event-details-list-${event.id}'),
        padding: EdgeInsets.zero,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                height: (constraints.maxWidth / 1.45).clamp(240.0, 430.0),
                child: WclaAssetImage(
                  event.imageAsset,
                  fit: BoxFit.cover,
                  semanticLabel: title,
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 20, 21, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  key: ValueKey('event-title-${event.id}'),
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
                if (event.venue case final venue?) ...[
                  const SizedBox(height: 19),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFCF8),
                      border: Border.all(color: const Color(0xFFEEDFCF)),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: AppColors.copper,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr('events.venue', fallback: 'Venue'),
                                style: const TextStyle(
                                  color: AppColors.ink,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                venue,
                                style: const TextStyle(
                                  color: Color(0xFF5D4B40),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (event.schedule != null ||
                    event.time != null ||
                    event.price != null) ...[
                  const SizedBox(height: 12),
                  _EventFacts(event: event),
                ],
                const SizedBox(height: 18),
                Text(
                  context.tr(
                    event.isArchived || event.schedule == null
                        ? 'events.archivedNotice'
                        : 'events.currentNotice',
                    fallback:
                        event.isArchived || event.schedule == null
                            ? 'The official gallery does not list a confirmed upcoming date or availability. No booking has been made.'
                            : 'Schedule and availability may change. Confirm the latest details on the official booking page. No booking has been made.',
                  ),
                  style: TextStyle(
                    color: Color(0xFF88776B),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                key: ValueKey('view-event-${event.id}'),
                onPressed: () => _openOfficialPage(context, forBooking: false),
                icon: const Icon(Icons.info_outline_rounded),
                label: Text(
                  context.tr('events.view', fallback: 'See more'),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.brown,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.icon(
                key: ValueKey('book-event-${event.id}'),
                onPressed: () => _openOfficialPage(context, forBooking: true),
                icon: const Icon(Icons.confirmation_number_outlined),
                label: Text(
                  context.tr(
                    'events.checkBooking',
                    fallback: 'Continue booking',
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.brown,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventFacts extends StatelessWidget {
  const _EventFacts({required this.event});

  final WclaEvent event;

  @override
  Widget build(BuildContext context) {
    final facts = <(IconData, String, String)>[
      if (event.schedule case final schedule?)
        (Icons.event_outlined, 'events.schedule', schedule),
      if (event.time case final time?) (Icons.access_time, 'events.time', time),
      if (event.price case final price?)
        (Icons.payments_outlined, 'events.price', price),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF8),
        border: Border.all(color: const Color(0xFFEEDFCF)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var index = 0; index < facts.length; index++) ...[
            if (index > 0) const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(facts[index].$1, color: AppColors.copper, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${context.tr(facts[index].$2, fallback: switch (facts[index].$2) {
                      'events.schedule' => 'Schedule',
                      'events.time' => 'Time',
                      _ => 'Price',
                    })}: ${facts[index].$3}',
                    style: const TextStyle(
                      color: Color(0xFF5D4B40),
                      height: 1.35,
                    ),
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
