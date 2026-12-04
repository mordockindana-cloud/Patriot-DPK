// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsAnimationsGen {
  const $AssetsAnimationsGen();

  /// File path: assets/animations/loading.json
  String get loading => 'assets/animations/loading.json';

  /// File path: assets/animations/order_success.json
  String get orderSuccess => 'assets/animations/order_success.json';

  /// List of all assets
  List<String> get values => [loading, orderSuccess];
}

class $AssetsArchiveGen {
  const $AssetsArchiveGen();

  /// File path: assets/archive/sounds.zip
  String get sounds => 'assets/archive/sounds.zip';

  /// List of all assets
  List<String> get values => [sounds];
}

class $AssetsAudioGen {
  const $AssetsAudioGen();

  /// File path: assets/audio/beep.wav
  String get beep => 'assets/audio/beep.wav';

  /// File path: assets/audio/click.wav
  String get click => 'assets/audio/click.wav';

  /// File path: assets/audio/success.wav
  String get success => 'assets/audio/success.wav';

  /// List of all assets
  List<String> get values => [beep, click, success];
}

class $AssetsBinaryGen {
  const $AssetsBinaryGen();

  /// File path: assets/binary/prepopulated.db
  String get prepopulated => 'assets/binary/prepopulated.db';

  /// File path: assets/binary/sample.bin
  String get sample => 'assets/binary/sample.bin';

  /// List of all assets
  List<String> get values => [prepopulated, sample];
}

class $AssetsDataGen {
  const $AssetsDataGen();

  /// File path: assets/data/cities.csv
  String get citiesCsv => 'assets/data/cities.csv';

  /// File path: assets/data/cities.json
  String get citiesJson => 'assets/data/cities.json';

  /// File path: assets/data/countries.json
  String get countries => 'assets/data/countries.json';

  /// File path: assets/data/faq.json
  String get faq => 'assets/data/faq.json';

  /// File path: assets/data/privacy.txt
  String get privacy => 'assets/data/privacy.txt';

  /// File path: assets/data/theme_config.json
  String get themeConfig => 'assets/data/theme_config.json';

  /// List of all assets
  List<String> get values => [
    citiesCsv,
    citiesJson,
    countries,
    faq,
    privacy,
    themeConfig,
  ];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/badge.svg
  SvgGenImage get badge => const SvgGenImage('assets/icons/badge.svg');

  /// File path: assets/icons/logo.svg
  SvgGenImage get logo => const SvgGenImage('assets/icons/logo.svg');

  /// File path: assets/icons/map.svg
  SvgGenImage get map => const SvgGenImage('assets/icons/map.svg');

  /// File path: assets/icons/wallet.svg
  SvgGenImage get wallet => const SvgGenImage('assets/icons/wallet.svg');

  /// List of all assets
  List<SvgGenImage> get values => [badge, logo, map, wallet];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/after.png
  AssetGenImage get after => const AssetGenImage('assets/images/after.png');

  /// File path: assets/images/avatar.png
  AssetGenImage get avatar => const AssetGenImage('assets/images/avatar.png');

  /// File path: assets/images/banner.png
  AssetGenImage get banner => const AssetGenImage('assets/images/banner.png');

  /// File path: assets/images/before.png
  AssetGenImage get before => const AssetGenImage('assets/images/before.png');

  /// File path: assets/images/gallery_1.png
  AssetGenImage get gallery1 =>
      const AssetGenImage('assets/images/gallery_1.png');

  /// File path: assets/images/gallery_2.png
  AssetGenImage get gallery2 =>
      const AssetGenImage('assets/images/gallery_2.png');

  /// File path: assets/images/gallery_3.png
  AssetGenImage get gallery3 =>
      const AssetGenImage('assets/images/gallery_3.png');

  /// File path: assets/images/gallery_4.png
  AssetGenImage get gallery4 =>
      const AssetGenImage('assets/images/gallery_4.png');

  /// File path: assets/images/gallery_5.png
  AssetGenImage get gallery5 =>
      const AssetGenImage('assets/images/gallery_5.png');

  /// File path: assets/images/gallery_6.png
  AssetGenImage get gallery6 =>
      const AssetGenImage('assets/images/gallery_6.png');

  /// File path: assets/images/heavy.jpg
  AssetGenImage get heavy => const AssetGenImage('assets/images/heavy.jpg');

  /// File path: assets/images/tile.png
  AssetGenImage get tile => const AssetGenImage('assets/images/tile.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    after,
    avatar,
    banner,
    before,
    gallery1,
    gallery2,
    gallery3,
    gallery4,
    gallery5,
    gallery6,
    heavy,
    tile,
  ];
}

abstract final class Assets {
  static const $AssetsAnimationsGen animations = $AssetsAnimationsGen();
  static const $AssetsArchiveGen archive = $AssetsArchiveGen();
  static const $AssetsAudioGen audio = $AssetsAudioGen();
  static const $AssetsBinaryGen binary = $AssetsBinaryGen();
  static const $AssetsDataGen data = $AssetsDataGen();
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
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

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
