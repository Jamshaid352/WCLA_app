import 'package:flutter/material.dart';

import '../widgets/in_app_browser_sheet.dart';

Future<bool> launchInAppBrowser(
  BuildContext context,
  Uri uri, {
  String? title,
}) async {
  if ((uri.scheme != 'https' && uri.scheme != 'http') || uri.host.isEmpty) {
    throw ArgumentError.value(uri, 'uri', 'A valid web address is required.');
  }

  // Opens on the current tab: full size, with the app footer still visible.
  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder:
          (_) => InAppBrowserSheet(
            key: ValueKey('in-app-browser:${uri.toString()}'),
            uri: uri,
            title: title,
          ),
    ),
  );
  return true;
}
