import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../theme/app_colors.dart';

class InAppBrowserSheet extends StatefulWidget {
  const InAppBrowserSheet({required this.uri, this.title, super.key});

  final Uri uri;
  final String? title;

  @override
  State<InAppBrowserSheet> createState() => _InAppBrowserSheetState();
}

class _InAppBrowserSheetState extends State<InAppBrowserSheet> {
  late final WebViewController _controller;
  late final Future<void> _controllerReady;
  int _progress = 0;
  bool _hasLoadError = false;
  bool _canGoBack = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController();
    _controllerReady = _configureController();
  }

  Future<void> _syncCanGoBack() async {
    try {
      final canGoBack = await _controller.canGoBack();
      if (mounted && canGoBack != _canGoBack) {
        setState(() => _canGoBack = canGoBack);
      }
    } catch (_) {
      // Ignore navigation history check errors on platforms that do not support it.
    }
  }

  Future<void> _configureController() async {
    await _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await _controller.enableZoom(true);
    final platformController = _controller.platform;
    if (platformController is AndroidWebViewController) {
      await platformController.setUseWideViewPort(true);
    }
    await _controller.setNavigationDelegate(
      NavigationDelegate(
        onProgress: (progress) {
          if (mounted) setState(() => _progress = progress);
        },
        onPageStarted: (_) {
          if (mounted) {
            setState(() {
              _hasLoadError = false;
              _progress = 0;
            });
          }
        },
        onPageFinished: (_) {
          if (mounted) setState(() => _progress = 100);
          unawaited(_syncCanGoBack());
        },
        onUrlChange: (_) => unawaited(_syncCanGoBack()),
        onWebResourceError: (error) {
          if (error.isForMainFrame ?? true) {
            if (mounted) setState(() => _hasLoadError = true);
          }
        },
        onNavigationRequest: (request) {
          final target = Uri.tryParse(request.url);
          if (target == null) return NavigationDecision.prevent;
          if (target.scheme == 'http' || target.scheme == 'https') {
            return NavigationDecision.navigate;
          }
          unawaited(_openExternalLink(target));
          return NavigationDecision.prevent;
        },
      ),
    );
    await _controller.loadRequest(widget.uri);
  }

  Future<void> _openExternalLink(Uri uri) async {
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        _showExternalLinkError();
      }
    } catch (error) {
      if (mounted) _showExternalLinkError();
    }
  }

  void _showExternalLinkError() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Could not open this link.')));
  }

  @override
  Widget build(BuildContext context) {
    final headerTitle = widget.title ?? 'More to explore';
    // The phone's back button goes back inside the website first.
    return PopScope<Object?>(
      canPop: !_canGoBack,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_controller.goBack());
      },
      child: Scaffold(
        backgroundColor: AppColors.paper,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(
                height: 52,
                child: Row(
                  children: [
                    const SizedBox(width: 8),
                    if (_canGoBack)
                      IconButton(
                        tooltip: 'Back',
                        onPressed: () async {
                          if (await _controller.canGoBack()) {
                            await _controller.goBack();
                            await _syncCanGoBack();
                          }
                        },
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                    IconButton(
                      key: const ValueKey('close-in-app-browser'),
                      tooltip: 'Close',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                    Expanded(
                      child: Text(
                        headerTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          color: AppColors.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Reload',
                      onPressed: () => _controller.reload(),
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
              SizedBox(
                height: 2,
                child:
                    _progress < 100
                        ? LinearProgressIndicator(
                          value: _progress / 100,
                          color: AppColors.gold,
                          backgroundColor: const Color(0xFFE6D9CF),
                        )
                        : const ColoredBox(color: Color(0xFFE6D9CF)),
              ),
              Expanded(
                child: FutureBuilder<void>(
                  future: _controllerReady,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text(
                            'This page could not be opened. Check your connection and try again.',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }
                    if (snapshot.connectionState != ConnectionState.done) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return Stack(
                      children: [
                        WebViewWidget(
                          controller: _controller,
                          // Let the website handle two-axis scrolling and zoom gestures.
                          gestureRecognizers: {
                            Factory<OneSequenceGestureRecognizer>(
                              () => EagerGestureRecognizer(),
                            ),
                          },
                        ),
                        if (_hasLoadError)
                          const Center(
                            child: Card(
                              child: Padding(
                                padding: EdgeInsets.all(18),
                                child: Text(
                                  'This page could not be loaded. Check your connection and try again.',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
