import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/heritage_slide.dart';
import '../navigation/app_route_observer.dart';
import '../theme/app_colors.dart';
import 'wcla_asset_image.dart';

class HeroBanner extends StatefulWidget {
  const HeroBanner({
    required this.onTap,
    required this.onExplore,
    this.slides,
    this.isActive = true,
    super.key,
  });

  final ValueChanged<HeritageSlide> onTap;
  final VoidCallback onExplore;
  final List<HeritageSlide>? slides;
  final bool isActive;

  @override
  State<HeroBanner> createState() => _HeroBannerState();
}

class _HeroBannerState extends State<HeroBanner>
    with WidgetsBindingObserver, RouteAware {
  static const _slideDuration = Duration(seconds: 4);
  static const _transitionDuration = Duration(milliseconds: 450);

  final _pageController = PageController();
  Timer? _autoPlayTimer;
  PageRoute<dynamic>? _subscribedRoute;
  int _currentPage = 0;
  bool _isAppResumed = true;
  late bool _isRouteCurrent;

  List<HeritageSlide> get _slides => widget.slides ?? heritageSlides;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _isRouteCurrent = widget.isActive;
    _updateAutoPlay();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute<dynamic> && route != _subscribedRoute) {
      if (_subscribedRoute != null) {
        appRouteObserver.unsubscribe(this);
      }
      _subscribedRoute = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  @override
  void didUpdateWidget(covariant HeroBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slides?.length != widget.slides?.length &&
        _currentPage >= _slides.length) {
      _currentPage = 0;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _pageController.hasClients) {
          _pageController.jumpToPage(0);
        }
      });
    }
    if (oldWidget.isActive != widget.isActive) {
      _isRouteCurrent =
          widget.isActive && (ModalRoute.of(context)?.isCurrent ?? false);
      _updateAutoPlay();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _isAppResumed = state == AppLifecycleState.resumed;
    _updateAutoPlay();
  }

  @override
  void didPush() {
    _isRouteCurrent = widget.isActive;
    _updateAutoPlay();
  }

  @override
  void didPopNext() {
    _isRouteCurrent = widget.isActive;
    _updateAutoPlay();
  }

  @override
  void didPushNext() {
    _isRouteCurrent = false;
    _updateAutoPlay();
  }

  @override
  void didPop() {
    _isRouteCurrent = false;
    _updateAutoPlay();
  }

  void _startAutoPlay() {
    if (_autoPlayTimer != null || _slides.length < 2) return;
    _autoPlayTimer = Timer.periodic(_slideDuration, (_) {
      if (!_isAppResumed || !_isRouteCurrent || !_pageController.hasClients) {
        return;
      }
      final nextPage = (_currentPage + 1) % _slides.length;
      _pageController.animateToPage(
        nextPage,
        duration: _transitionDuration,
        curve: Curves.easeInOut,
      );
    });
  }

  void _pauseAutoPlay() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = null;
  }

  void _updateAutoPlay() {
    if (_isAppResumed && _isRouteCurrent) {
      _startAutoPlay();
    } else {
      _pauseAutoPlay();
    }
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: _transitionDuration,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pauseAutoPlay();
    WidgetsBinding.instance.removeObserver(this);
    appRouteObserver.unsubscribe(this);
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final textScale = MediaQuery.textScalerOf(context).scale(1);
          final baseHeight =
              constraints.maxWidth < 600
                  ? 236.0
                  : (constraints.maxWidth * .4).clamp(236.0, 360.0);
          final height = (baseHeight + ((textScale - 1) * 112).clamp(0, 144))
              .clamp(236.0, 500.0);
          return ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: SizedBox(
              height: height,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PageView.builder(
                    key: const ValueKey('heritage-slider'),
                    controller: _pageController,
                    itemCount: _slides.length,
                    onPageChanged: (page) {
                      setState(() => _currentPage = page);
                    },
                    itemBuilder: (context, index) {
                      final slide = _slides[index];
                      return GestureDetector(
                        onTap: () => widget.onTap(slide),
                        child: WclaAssetImage(
                          slide.image,
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, .35),
                          semanticLabel: slide.title,
                        ),
                      );
                    },
                  ),
                  const IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Color(0x090D1712),
                            Color(0xD90D1712),
                          ],
                          stops: [0, .38, 1],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 17,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IgnorePointer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Our Living\nHeritage',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'serif',
                                  fontSize:
                                      constraints.maxWidth < 360 ? 27 : 31,
                                  height: 1.03,
                                  fontWeight: FontWeight.w800,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black54,
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                context.tr(
                                  'home.heroDescription',
                                  fallback:
                                      'Explore centuries of history,\narchitecture and culture.',
                                ),
                                style: const TextStyle(
                                  color: Colors.white,
                                  height: 1.25,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black54,
                                      blurRadius: 5,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: widget.onExplore,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: AppColors.ink,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 17,
                              vertical: 9,
                            ),
                            minimumSize: const Size(0, 40),
                          ),
                          iconAlignment: IconAlignment.end,
                          icon: const Icon(
                            Icons.chevron_right_rounded,
                            size: 23,
                          ),
                          label: Text(
                            context.tr(
                              'home.exploreNow',
                              fallback: 'Explore Now',
                            ),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 18,
                    child: Semantics(
                      key: ValueKey('active-heritage-slide-$_currentPage'),
                      label:
                          'Slide ${_currentPage + 1} of ${_slides.length}',
                      child: Row(
                        children: List.generate(_slides.length, (index) {
                          final isActive = index == _currentPage;
                          return Semantics(
                            button: true,
                            label: 'Show ${_slides[index].title}',
                            selected: isActive,
                            child: GestureDetector(
                              key: ValueKey('heritage-slide-dot-$index'),
                              onTap: () => _goToPage(index),
                              behavior: HitTestBehavior.opaque,
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  width: isActive ? 17 : 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color:
                                        isActive
                                            ? AppColors.gold
                                            : Colors.white.withValues(
                                              alpha: .75,
                                            ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
