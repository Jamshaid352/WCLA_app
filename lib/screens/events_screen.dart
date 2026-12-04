import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/wcla_event.dart';
import '../theme/app_colors.dart';
import '../utils/in_app_browser.dart';
import '../state/app_content_store.dart';
import '../widgets/experience_card.dart';
import 'event_details_screen.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  Future<void> _openOfficialCalendar(BuildContext context) async {
    try {
      await launchInAppBrowser(
        context,
        Uri.https('walledcitylahore.gop.pk', '/events/'),
        title: 'Official Events Calendar',
      );
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.tr(
                'events.openError',
                fallback: 'Could not open the WCLA events calendar.',
              ),
            ),
          ),
        );
      }
    }
  }

  void _openEvent(BuildContext context, WclaEvent event) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => EventDetailsScreen(event: event)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final events = AppContentScope.of(context).events;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        title: Text(context.tr('events.title', fallback: 'WCLA Events')),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.tr(
                    'events.description',
                    fallback:
                        'Discover event categories from WCLA’s official galleries. Dates and availability are shown only when published; archived events are not presented as upcoming.',
                  ),
                  style: const TextStyle(
                    color: Color(0xFF66544A),
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    key: const ValueKey('open-official-events-calendar'),
                    onPressed: () => _openOfficialCalendar(context),
                    icon: const Icon(Icons.open_in_new, size: 17),
                    label: Text(
                      context.tr(
                        'events.liveCalendar',
                        fallback: 'Check the live events calendar',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns =
                    constraints.maxWidth >= 900
                        ? 3
                        : constraints.maxWidth >= 520
                        ? 2
                        : 1;
                final textScale = MediaQuery.textScalerOf(context).scale(1);
                final baseAspectRatio =
                    columns == 1
                        ? 1.55
                        : columns == 2
                        ? 0.82
                        : 0.72;
                final aspectRatio =
                    (baseAspectRatio - ((textScale - 1) * .32).clamp(0, .35))
                        .clamp(.65, 1.7)
                        .toDouble();
                return GridView.builder(
                  key: const ValueKey('events-list'),
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
                  itemCount: events.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13,
                    childAspectRatio: aspectRatio,
                  ),
                  itemBuilder: (context, index) {
                    final event = events[index];
                    final localizations = AppLocalizations.of(context);
                    return ExperienceCard(
                      key: ValueKey('event-card-${event.id}'),
                      title: localizations.content(
                        'event',
                        event.id,
                        'title',
                        event.title,
                      ),
                      description: localizations.content(
                        'event',
                        event.id,
                        'description',
                        event.description,
                      ),
                      imageAsset: event.imageAsset,
                      onTap: () => _openEvent(context, event),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
