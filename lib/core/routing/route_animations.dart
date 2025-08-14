import 'package:flutter/material.dart';

enum TransitionType {
  slideFromBottom,
  slideFromLeft,
  slideFromRight,
  fadeScale,
  zoom, // Added new zoom transition type
  none,
}

abstract class PageTransition {
  Widget buildTransition({
    required Animation<double> animation,
    required Animation<double> secondaryAnimation,
    required Widget child,
    Curve curve = Curves.easeInOut,
  });
}

class SlideFromBottomTransition implements PageTransition {
  @override
  Widget buildTransition({
    required Animation<double> animation,
    required Animation<double> secondaryAnimation,
    required Widget child,
    Curve curve = Curves.easeInOut,
  }) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0.0, 1.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: curve)),
      child: child,
    );
  }
}

class SlideFromLeftTransition implements PageTransition {
  @override
  Widget buildTransition({
    required Animation<double> animation,
    required Animation<double> secondaryAnimation,
    required Widget child,
    Curve curve = Curves.easeInOut,
  }) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(-1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: curve)),
      child: child,
    );
  }
}

class SlideFromRightTransition implements PageTransition {
  @override
  Widget buildTransition({
    required Animation<double> animation,
    required Animation<double> secondaryAnimation,
    required Widget child,
    Curve curve = Curves.easeInOut,
  }) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: curve)),
      child: child,
    );
  }
}

class FadeScaleTransition implements PageTransition {
  @override
  Widget buildTransition({
    required Animation<double> animation,
    required Animation<double> secondaryAnimation,
    required Widget child,
    Curve curve = Curves.easeInOut,
  }) {
    return FadeTransition(
      opacity: CurvedAnimation(parent: animation, curve: curve),
      child: ScaleTransition(
        scale: Tween<double>(
          begin: 0.8,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: curve)),
        child: child,
      ),
    );
  }
}

class ZoomTransition implements PageTransition {
  @override
  Widget buildTransition({
    required Animation<double> animation,
    required Animation<double> secondaryAnimation,
    required Widget child,
    Curve curve = Curves.easeInOut,
  }) {
    final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);
    return FadeTransition(
      opacity: curvedAnimation,
      child: ScaleTransition(
        scale: Tween<double>(
          begin: 0.85,
          end: 1.0,
        ).animate(curvedAnimation),
        child: child,
      ),
    );
  }
}

class RouteAnimations {
  static PageRouteBuilder buildPageRoute({
    required Widget page,
    required RouteSettings settings,
    required TransitionType transitionType,
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.decelerate,
  }) {
    if (transitionType == TransitionType.none) {
      return _buildNoTransition(settings: settings, page: page);
    }

    final transition = _getTransition(transitionType);

    return PageRouteBuilder(
      settings: settings,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return transition.buildTransition(
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          child: child,
          curve: curve,
        );
      },
    );
  }

  static PageTransition _getTransition(TransitionType transitionType) {
    switch (transitionType) {
      case TransitionType.slideFromBottom:
        return SlideFromBottomTransition();
      case TransitionType.slideFromLeft:
        return SlideFromLeftTransition();
      case TransitionType.slideFromRight:
        return SlideFromRightTransition();
      case TransitionType.fadeScale:
        return FadeScaleTransition();
      case TransitionType.zoom:
        return ZoomTransition();
      case TransitionType.none:
        throw ArgumentError('TransitionType.none should be handled separately');
    }
  }

  static PageRouteBuilder _buildNoTransition({
    required RouteSettings settings,
    required Widget page,
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
    );
  }
}
