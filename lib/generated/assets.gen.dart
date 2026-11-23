// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/cloud.svg
  String get cloud => 'assets/icons/cloud.svg';

  /// File path: assets/icons/cloud_angled_rain_zap.svg
  String get cloudAngledRainZap => 'assets/icons/cloud_angled_rain_zap.svg';

  /// File path: assets/icons/cloud_little_rain.svg
  String get cloudLittleRain => 'assets/icons/cloud_little_rain.svg';

  /// File path: assets/icons/ic_gear.svg
  String get icGear => 'assets/icons/ic_gear.svg';

  /// File path: assets/icons/ic_memo.svg
  String get icMemo => 'assets/icons/ic_memo.svg';

  /// File path: assets/icons/ic_menu_forecast.svg
  String get icMenuForecast => 'assets/icons/ic_menu_forecast.svg';

  /// File path: assets/icons/ic_menu_sun.svg
  String get icMenuSun => 'assets/icons/ic_menu_sun.svg';

  /// File path: assets/icons/ic_pin.svg
  String get icPin => 'assets/icons/ic_pin.svg';

  /// File path: assets/icons/logo.svg
  String get logo => 'assets/icons/logo.svg';

  /// File path: assets/icons/slow_wind.svg
  String get slowWind => 'assets/icons/slow_wind.svg';

  /// File path: assets/icons/sun.svg
  String get sun => 'assets/icons/sun.svg';

  /// File path: assets/icons/sun_cloud.svg
  String get sunCloud => 'assets/icons/sun_cloud.svg';

  /// File path: assets/icons/sun_cloud_little_rain.svg
  String get sunCloudLittleRain => 'assets/icons/sun_cloud_little_rain.svg';

  /// File path: assets/icons/sun_cloud_zap.svg
  String get sunCloudZap => 'assets/icons/sun_cloud_zap.svg';

  /// File path: assets/icons/sun_slow_wind.svg
  String get sunSlowWind => 'assets/icons/sun_slow_wind.svg';

  /// List of all assets
  List<String> get values => [
    cloud,
    cloudAngledRainZap,
    cloudLittleRain,
    icGear,
    icMemo,
    icMenuForecast,
    icMenuSun,
    icPin,
    logo,
    slowWind,
    sun,
    sunCloud,
    sunCloudLittleRain,
    sunCloudZap,
    sunSlowWind,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/location_permission.png
  AssetGenImage get locationPermission =>
      const AssetGenImage('assets/images/location_permission.png');

  /// File path: assets/images/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/images/logo.png');

  /// File path: assets/images/notification_permission.png
  AssetGenImage get notificationPermission =>
      const AssetGenImage('assets/images/notification_permission.png');

  /// File path: assets/images/splash.png
  AssetGenImage get splash => const AssetGenImage('assets/images/splash.png');

  /// File path: assets/images/welcome1.png
  AssetGenImage get welcome1 =>
      const AssetGenImage('assets/images/welcome1.png');

  /// File path: assets/images/welcome2.png
  AssetGenImage get welcome2 =>
      const AssetGenImage('assets/images/welcome2.png');

  /// File path: assets/images/welcome3.png
  AssetGenImage get welcome3 =>
      const AssetGenImage('assets/images/welcome3.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    locationPermission,
    logo,
    notificationPermission,
    splash,
    welcome1,
    welcome2,
    welcome3,
  ];
}

class $AssetsMapStylesGen {
  const $AssetsMapStylesGen();

  /// File path: assets/map_styles/dark.json
  String get dark => 'assets/map_styles/dark.json';

  /// List of all assets
  List<String> get values => [dark];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsMapStylesGen mapStyles = $AssetsMapStylesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
