import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final int selectedIndex;
  final void Function(int index, String label) onSelected;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final tabHeight = (60 + ((textScale - 1) * 18).clamp(0, 40)).toDouble();
    final tabs = [
      _NavigationTab(
        context.tr('nav.home', fallback: 'Home'),
        Icons.home_rounded,
      ),
      _NavigationTab(
        context.tr('nav.heritage', fallback: 'Heritage'),
        Icons.account_balance_outlined,
      ),
      _NavigationTab(
        context.tr('nav.events', fallback: 'Events'),
        Icons.event_outlined,
      ),
      _NavigationTab(
        context.tr('nav.tours', fallback: 'Tours'),
        Icons.confirmation_number_outlined,
      ),
      _NavigationTab(
        context.tr('nav.more', fallback: 'More'),
        Icons.grid_view_rounded,
      ),
    ];

    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(7, 4, 7, 5),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.brown,
          borderRadius: BorderRadius.circular(40),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F38190D),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final tab = tabs[index];
            final selected = selectedIndex == index;
            return Expanded(
              child: Semantics(
                selected: selected,
                button: true,
                child: InkWell(
                  key: ValueKey('bottom-tab-$index'),
                  borderRadius: BorderRadius.circular(28),
                  onTap: () => onSelected(index, tab.label),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: tabHeight,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.gold : Colors.transparent,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          tab.icon,
                          size: 23,
                          color: selected ? AppColors.brown : Colors.white,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tab.label,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: selected ? AppColors.brown : Colors.white,
                            fontSize: 11,
                            height: 1,
                            fontWeight:
                                selected ? FontWeight.w800 : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavigationTab {
  const _NavigationTab(this.label, this.icon);

  final String label;
  final IconData icon;
}
