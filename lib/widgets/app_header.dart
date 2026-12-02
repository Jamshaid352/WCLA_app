import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'wcla_asset_image.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    required this.onNotifications,
    required this.onSearch,
    super.key,
  });

  final VoidCallback onNotifications;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 6, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // One row in both portrait and landscape.
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: _AuthorityBrand(width: constraints.maxWidth)),
              const SizedBox(width: 4),
              _HeaderActions(
                onNotifications: onNotifications,
                onSearch: onSearch,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AuthorityBrand extends StatelessWidget {
  const _AuthorityBrand({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final compact = width < 360;
    final titleSize = compact ? 12.5 : 14.0;
    final subtitleSize = compact ? 9.0 : 9.5;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        WclaAssetImage(
          'assets/wcla-logo.jpeg',
          fit: BoxFit.contain,
          width: compact ? 36 : 43,
          height: compact ? 48 : 54,
          semanticLabel: 'Walled City of Lahore Authority logo',
        ),
        const SizedBox(width: 8),
        Container(width: 1, height: compact ? 38 : 42, color: const Color(0xFFD8BCA2)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  'PUNJAB WALLED CITIES',
                  softWrap: false,
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  style: TextStyle(
                    color: AppColors.ink,
                    fontFamily: 'serif',
                    fontWeight: FontWeight.w800,
                    fontSize: titleSize,
                    letterSpacing: compact ? 0 : .1,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  '& HERITAGE AREAS AUTHORITY',
                  softWrap: false,
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  style: TextStyle(
                    color: AppColors.ink,
                    fontFamily: 'serif',
                    fontWeight: FontWeight.w600,
                    fontSize: subtitleSize,
                    letterSpacing: compact ? 0 : .1,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeaderActions extends StatelessWidget {
  const _HeaderActions({required this.onNotifications, required this.onSearch});

  final VoidCallback onNotifications;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(
          icon: Icons.search_rounded,
          tooltip: context.tr('app.search', fallback: 'Search'),
          onPressed: onSearch,
        ),
        _button(
          icon: Icons.notifications_none_rounded,
          tooltip: context.tr('app.notifications', fallback: 'Notifications'),
          onPressed: onNotifications,
        ),
        Builder(
          builder:
              (context) => _button(
                icon: Icons.menu_rounded,
                tooltip: context.tr('app.openMenu', fallback: 'Open menu'),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
        ),
      ],
    );
  }

  Widget _button({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 36,
      height: 44,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 26),
      ),
    );
  }
}
