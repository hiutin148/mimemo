// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i11;
import 'package:material_ui/material_ui.dart' as _i13;
import 'package:mimemo/models/entities/one_minute_cast/one_minute_cast.dart'
    as _i15;
import 'package:mimemo/ui/screens/air_quality/air_quality_screen.dart' as _i1;
import 'package:mimemo/ui/screens/bottom_nav/bottom_nav_screen.dart' as _i2;
import 'package:mimemo/ui/screens/daily/daily_screen.dart' as _i3;
import 'package:mimemo/ui/screens/home/home_cubit.dart' as _i12;
import 'package:mimemo/ui/screens/home/home_screen.dart' as _i4;
import 'package:mimemo/ui/screens/hourly/hourly_cubit.dart' as _i14;
import 'package:mimemo/ui/screens/hourly/hourly_screen.dart' as _i5;
import 'package:mimemo/ui/screens/onboarding/onboarding_screen.dart' as _i6;
import 'package:mimemo/ui/screens/precipitation/precipitation_screen.dart'
    as _i7;
import 'package:mimemo/ui/screens/radar/radar_screen.dart' as _i8;
import 'package:mimemo/ui/screens/search_location/search_location_screen.dart'
    as _i9;
import 'package:mimemo/ui/screens/splash/splash_screen.dart' as _i10;

/// generated route for
/// [_i1.AirQualityScreen]
class AirQualityRoute extends _i11.PageRouteInfo<AirQualityRouteArgs> {
  AirQualityRoute({
    required _i12.HomeCubit homeCubit,
    _i13.Key? key,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         AirQualityRoute.name,
         args: AirQualityRouteArgs(homeCubit: homeCubit, key: key),
         initialChildren: children,
       );

  static const String name = 'AirQualityRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AirQualityRouteArgs>();
      return _i1.AirQualityScreen(homeCubit: args.homeCubit, key: args.key);
    },
  );
}

class AirQualityRouteArgs {
  const AirQualityRouteArgs({required this.homeCubit, this.key});

  final _i12.HomeCubit homeCubit;

  final _i13.Key? key;

  @override
  String toString() {
    return 'AirQualityRouteArgs{homeCubit: $homeCubit, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AirQualityRouteArgs) return false;
    return homeCubit == other.homeCubit && key == other.key;
  }

  @override
  int get hashCode => homeCubit.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i2.BottomNavScreen]
class BottomNavRoute extends _i11.PageRouteInfo<void> {
  const BottomNavRoute({List<_i11.PageRouteInfo>? children})
    : super(BottomNavRoute.name, initialChildren: children);

  static const String name = 'BottomNavRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i2.BottomNavScreen();
    },
  );
}

/// generated route for
/// [_i3.DailyScreen]
class DailyRoute extends _i11.PageRouteInfo<void> {
  const DailyRoute({List<_i11.PageRouteInfo>? children})
    : super(DailyRoute.name, initialChildren: children);

  static const String name = 'DailyRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i3.DailyScreen();
    },
  );
}

/// generated route for
/// [_i4.HomeScreen]
class HomeRoute extends _i11.PageRouteInfo<void> {
  const HomeRoute({List<_i11.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomeScreen();
    },
  );
}

/// generated route for
/// [_i5.HourlyScreen]
class HourlyRoute extends _i11.PageRouteInfo<void> {
  const HourlyRoute({List<_i11.PageRouteInfo>? children})
    : super(HourlyRoute.name, initialChildren: children);

  static const String name = 'HourlyRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i5.HourlyScreen();
    },
  );
}

/// generated route for
/// [_i6.OnboardingScreen]
class OnboardingRoute extends _i11.PageRouteInfo<void> {
  const OnboardingRoute({List<_i11.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i6.OnboardingScreen();
    },
  );
}

/// generated route for
/// [_i7.PrecipitationScreen]
class PrecipitationRoute extends _i11.PageRouteInfo<PrecipitationRouteArgs> {
  PrecipitationRoute({
    required _i14.HourlyCubit hourlyCubit,
    _i15.OneMinuteCast? oneMinuteCast,
    _i13.Key? key,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         PrecipitationRoute.name,
         args: PrecipitationRouteArgs(
           hourlyCubit: hourlyCubit,
           oneMinuteCast: oneMinuteCast,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'PrecipitationRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PrecipitationRouteArgs>();
      return _i7.PrecipitationScreen(
        hourlyCubit: args.hourlyCubit,
        oneMinuteCast: args.oneMinuteCast,
        key: args.key,
      );
    },
  );
}

class PrecipitationRouteArgs {
  const PrecipitationRouteArgs({
    required this.hourlyCubit,
    this.oneMinuteCast,
    this.key,
  });

  final _i14.HourlyCubit hourlyCubit;

  final _i15.OneMinuteCast? oneMinuteCast;

  final _i13.Key? key;

  @override
  String toString() {
    return 'PrecipitationRouteArgs{hourlyCubit: $hourlyCubit, oneMinuteCast: $oneMinuteCast, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PrecipitationRouteArgs) return false;
    return hourlyCubit == other.hourlyCubit &&
        oneMinuteCast == other.oneMinuteCast &&
        key == other.key;
  }

  @override
  int get hashCode =>
      hourlyCubit.hashCode ^ oneMinuteCast.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i8.RadarScreen]
class RadarRoute extends _i11.PageRouteInfo<void> {
  const RadarRoute({List<_i11.PageRouteInfo>? children})
    : super(RadarRoute.name, initialChildren: children);

  static const String name = 'RadarRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i8.RadarScreen();
    },
  );
}

/// generated route for
/// [_i9.SearchLocationScreen]
class SearchLocationRoute extends _i11.PageRouteInfo<SearchLocationRouteArgs> {
  SearchLocationRoute({
    required _i12.HomeCubit homeCubit,
    _i13.Key? key,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         SearchLocationRoute.name,
         args: SearchLocationRouteArgs(homeCubit: homeCubit, key: key),
         initialChildren: children,
       );

  static const String name = 'SearchLocationRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SearchLocationRouteArgs>();
      return _i9.SearchLocationScreen(homeCubit: args.homeCubit, key: args.key);
    },
  );
}

class SearchLocationRouteArgs {
  const SearchLocationRouteArgs({required this.homeCubit, this.key});

  final _i12.HomeCubit homeCubit;

  final _i13.Key? key;

  @override
  String toString() {
    return 'SearchLocationRouteArgs{homeCubit: $homeCubit, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SearchLocationRouteArgs) return false;
    return homeCubit == other.homeCubit && key == other.key;
  }

  @override
  int get hashCode => homeCubit.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i10.SplashScreen]
class SplashRoute extends _i11.PageRouteInfo<void> {
  const SplashRoute({List<_i11.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i10.SplashScreen();
    },
  );
}
