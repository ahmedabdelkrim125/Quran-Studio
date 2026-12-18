import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_clear/core/di/injection.dart';
import 'package:quran_clear/feat/enhancement/logic/enhancement_cubit.dart';
import 'package:quran_clear/feat/enhancement/ui/enhancement_screen.dart';
import 'package:quran_clear/feat/home/ui/home_screen.dart';
import 'package:quran_clear/feat/library/data/models/audio_item.dart';
import 'package:quran_clear/feat/library/logic/library_cubit.dart';
import 'package:quran_clear/feat/library/ui/library_screen.dart';
import 'package:quran_clear/feat/recording/logic/recording_cubit.dart';
import 'package:quran_clear/feat/recording/ui/recording_screen.dart';
import 'package:quran_clear/feat/splash/ui/splash_screen.dart';

import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return _fade(const HomeScreen(), settings);
      case AppRoutes.recording:
        return _slideFade(
          BlocProvider(
            create: (_) => getIt<RecordingCubit>(),
            child: const RecordingScreen(),
          ),
          settings,
        );
      case AppRoutes.library:
        return _slideFade(
          BlocProvider(
            create: (_) => getIt<LibraryCubit>(),
            child: const LibraryScreen(),
          ),
          settings,
        );
      case AppRoutes.enhancement:
        final item = settings.arguments;
        if (item is AudioItem) {
          return _slideFade(
            BlocProvider(
              create: (_) => getIt<EnhancementCubit>(param1: item),
              child: const EnhancementScreen(),
            ),
            settings,
          );
        }
        return _fade(const HomeScreen(), settings);
      case AppRoutes.splash:
      default:
        return _fade(const SplashScreen(), settings);
    }
  }

  static PageRoute<dynamic> _fade(Widget page, RouteSettings settings) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static PageRoute<dynamic> _slideFade(Widget page, RouteSettings settings) {
    final curve = CurveTween(curve: Curves.easeOutCubic);
    final offset = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    );

    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 420),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation.drive(curve),
          child: SlideTransition(
            position: animation.drive(offset.chain(curve)),
            child: child,
          ),
        );
      },
    );
  }
}
