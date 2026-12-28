import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/theme/app_theme.dart';
import 'package:shotgun/widgets/shotgun_logo.dart';

/// Renders all brand PNG assets directly from [ShotgunLogoPainter] and writes
/// canonical standalone SVG masters under `assets/brand/`.
///
/// Run with:
///   flutter test tool/render_brand_assets_test.dart
void main() {
  testWidgets('Render brand PNG assets and SVG masters', (tester) async {
    await tester.runAsync(() async {
      await _renderPng(
        path: 'assets/icon/foreground.png',
        size: 1024,
        painter: const ShotgunLogoPainter(
          contentScale: 0.57,
          detail: ShotgunLogoDetail.detailed,
        ),
      );

      await _renderPng(
        path: 'assets/icon/monochrome.png',
        size: 1024,
        painter: const ShotgunLogoPainter(
          monochrome: true,
          monochromeColor: Colors.white,
          contentScale: 0.57,
          detail: ShotgunLogoDetail.compact,
        ),
      );

      await _renderPng(
        path: 'assets/icon/icon_legacy.png',
        size: 1024,
        fillBackground: AppTheme.asphaltDeep,
        painter: const ShotgunLogoPainter(
          contentScale: 0.80,
          detail: ShotgunLogoDetail.detailed,
        ),
      );

      await _renderPng(
        path: 'android/app/src/main/res/drawable-nodpi/splash_logo.png',
        size: 1024,
        painter: const ShotgunLogoPainter(
          contentScale: 0.57,
          detail: ShotgunLogoDetail.detailed,
        ),
      );

      await _renderPng(
        path: 'images/playStoreIcon512x512.png',
        size: 512,
        fillBackground: AppTheme.asphaltDeep,
        painter: const ShotgunLogoPainter(
          contentScale: 0.80,
          detail: ShotgunLogoDetail.detailed,
        ),
      );

      // Transparent icon used to composite images/featureGraphic1024x500.png
      await _renderPng(
        path: 'images/_feature_icon_tmp.png',
        size: 360,
        painter: const ShotgunLogoPainter(
          contentScale: 0.94,
          detail: ShotgunLogoDetail.detailed,
        ),
      );

      // Write canonical SVG masters (pure vector, no external dependencies)
      _writeFile('assets/brand/shotgun_logo.svg', _buildSvg(monochrome: false));
      _writeFile(
        'assets/brand/shotgun_logo_monochrome.svg',
        _buildSvg(monochrome: true),
      );
    });

    expect(File('assets/icon/foreground.png').existsSync(), isTrue);
    expect(File('assets/icon/monochrome.png').existsSync(), isTrue);
    expect(File('assets/icon/icon_legacy.png').existsSync(), isTrue);
    expect(
      File('android/app/src/main/res/drawable-nodpi/splash_logo.png').existsSync(),
      isTrue,
    );
    expect(File('images/playStoreIcon512x512.png').existsSync(), isTrue);
    expect(File('assets/brand/shotgun_logo.svg').existsSync(), isTrue);
    expect(File('assets/brand/shotgun_logo_monochrome.svg').existsSync(), isTrue);
  });
}

Future<void> _renderPng({
  required String path,
  required int size,
  required CustomPainter painter,
  Color? fillBackground,
}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(
    recorder,
    Rect.fromLTWH(0, 0, size.toDouble(), size.toDouble()),
  );

  if (fillBackground != null) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.toDouble(), size.toDouble()),
      Paint()..color = fillBackground,
    );
  }

  painter.paint(canvas, Size(size.toDouble(), size.toDouble()));

  final picture = recorder.endRecording();
  final image = await picture.toImage(size, size);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  picture.dispose();
  image.dispose();

  if (byteData == null) {
    throw StateError('Failed to encode PNG for $path');
  }
  final bytes = Uint8List.view(byteData.buffer);
  final file = File(path);
  file.parent.createSync(recursive: true);
  await file.writeAsBytes(bytes, flush: true);
}

void _writeFile(String path, String contents) {
  final file = File(path);
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(contents, flush: true);
}

String _fmt(double n) => n.toStringAsFixed(2);

String _buildSvg({required bool monochrome}) {
  const cx = 512.0;
  const cy = 560.0;
  const bezelR = 286.0;
  const greenR = 248.0;
  const dialR = 224.0;
  const monoDialR = 232.0;

  const asphalt = '#101216';
  const white = '#F1F3F5';
  const green = '#1E8E5A';
  const amber = '#F59E0B';

  const nonCardinal = [30.0, 60.0, 120.0, 150.0, 210.0, 240.0, 300.0, 330.0];
  final rIn = 186.0;
  final rOut = monochrome ? 214.0 : 212.0;
  final tickSw = monochrome ? 15.5 : 13.0;

  final sCurveD = 'M ${_fmt(cx - 42)},${_fmt(cy + 168)} '
      'C ${_fmt(cx + 88)},${_fmt(cy + 114)} ${_fmt(cx + 80)},${_fmt(cy + 32)} ${_fmt(cx)},${_fmt(cy)} '
      'C ${_fmt(cx - 80)},${_fmt(cy - 32)} ${_fmt(cx - 88)},${_fmt(cy - 114)} ${_fmt(cx + 42)},${_fmt(cy - 168)}';

  final ticksBuffer = StringBuffer();
  for (final deg in nonCardinal) {
    final rad = (deg - 90.0) * math.pi / 180.0;
    final x1 = cx + rIn * math.cos(rad);
    final y1 = cy + rIn * math.sin(rad);
    final x2 = cx + rOut * math.cos(rad);
    final y2 = cy + rOut * math.sin(rad);
    ticksBuffer.writeln(
      '  <line x1="${_fmt(x1)}" y1="${_fmt(y1)}" x2="${_fmt(x2)}" y2="${_fmt(y2)}" '
      'stroke="${monochrome ? '#FFFFFF' : white}" stroke-width="${_fmt(tickSw)}" stroke-linecap="round"/>',
    );
  }

  // Compute dash paths from PathMetric matching ShotgunLogoPainter exactly
  final centerline = ShotgunLogoPainter.buildSCurveCenterline();
  final metric = centerline.computeMetrics().first;
  final totalLen = metric.length;
  const dashStarts = [0.11, 0.25, 0.39, 0.53, 0.67, 0.81];
  const dashLen = 0.08;
  final dashesBuffer = StringBuffer();
  for (final s0 in dashStarts) {
    final d0 = s0 * totalLen;
    final d1 = (s0 + dashLen) * totalLen;
    final pts = <String>[];
    for (var k = 0; k <= 12; k++) {
      final t = metric.getTangentForOffset(d0 + (d1 - d0) * (k / 12.0));
      if (t != null) {
        pts.add('${k == 0 ? 'M' : 'L'} ${_fmt(t.position.dx)},${_fmt(t.position.dy)}');
      }
    }
    dashesBuffer.writeln(
      '    <path d="${pts.join(' ')}" fill="none" stroke="${monochrome ? '#FFFFFF' : white}" '
      'stroke-width="9.0" stroke-linecap="butt" stroke-linejoin="round"/>',
    );
  }

  if (monochrome) {
    return '''<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">
  <defs>
    <clipPath id="road-clip">
      <rect x="${_fmt(cx - 129)}" y="${_fmt(cy - 129)}" width="258" height="258" rx="15" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})"/>
    </clipPath>
    <clipPath id="dash-clip">
      <rect x="${_fmt(cx - 121)}" y="${_fmt(cy - 121)}" width="242" height="242" rx="13" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})"/>
    </clipPath>
    <mask id="mono-cutout">
      <rect width="1024" height="1024" fill="#FFFFFF"/>
      <circle cx="${_fmt(cx)}" cy="${_fmt(cy)}" r="${_fmt(monoDialR)}" fill="#000000"/>
    </mask>
    <mask id="diamond-cutout">
      <rect width="1024" height="1024" fill="#FFFFFF"/>
      <rect x="${_fmt(cx - 134)}" y="${_fmt(cy - 134)}" width="268" height="268" rx="19" fill="none" stroke="#000000" stroke-width="10" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})"/>
      <g clip-path="url(#road-clip)">
        <path d="$sCurveD" fill="none" stroke="#000000" stroke-width="74" stroke-linecap="butt" stroke-linejoin="round"/>
      </g>
    </mask>
  </defs>
  <rect x="${_fmt(cx - 29)}" y="${_fmt(cy - bezelR - 52)}" width="58" height="70" rx="5" fill="#FFFFFF"/>
  <rect x="${_fmt(cx - 64)}" y="${_fmt(cy - bezelR - 106)}" width="128" height="62" rx="18" fill="#FFFFFF"/>
  <g transform="rotate(-42 ${_fmt(cx)} ${_fmt(cy)})">
    <rect x="${_fmt(cx - 23)}" y="${_fmt(cy - bezelR - 44)}" width="46" height="62" rx="5" fill="#FFFFFF"/>
    <rect x="${_fmt(cx - 47)}" y="${_fmt(cy - bezelR - 88)}" width="94" height="52" rx="15" fill="#FFFFFF"/>
  </g>
  <g transform="rotate(42 ${_fmt(cx)} ${_fmt(cy)})">
    <rect x="${_fmt(cx - 23)}" y="${_fmt(cy - bezelR - 44)}" width="46" height="62" rx="5" fill="#FFFFFF"/>
    <rect x="${_fmt(cx - 47)}" y="${_fmt(cy - bezelR - 88)}" width="94" height="52" rx="15" fill="#FFFFFF"/>
  </g>
  <circle cx="${_fmt(cx)}" cy="${_fmt(cy)}" r="${_fmt(bezelR)}" fill="#FFFFFF" mask="url(#mono-cutout)"/>
${ticksBuffer.toString()}  <rect x="${_fmt(cx - 152)}" y="${_fmt(cy - 152)}" width="304" height="304" rx="28" fill="#FFFFFF" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})" mask="url(#diamond-cutout)"/>
  <g clip-path="url(#dash-clip)">
${dashesBuffer.toString()}  </g>
</svg>
''';
  }

  return '''<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">
  <defs>
    <clipPath id="road-clip">
      <rect x="${_fmt(cx - 129)}" y="${_fmt(cy - 129)}" width="258" height="258" rx="15" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})"/>
    </clipPath>
    <clipPath id="dash-clip">
      <rect x="${_fmt(cx - 121)}" y="${_fmt(cy - 121)}" width="242" height="242" rx="13" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})"/>
    </clipPath>
  </defs>
  <rect x="${_fmt(cx - 29)}" y="${_fmt(cy - bezelR - 52)}" width="58" height="70" rx="5" fill="$green"/>
  <rect x="${_fmt(cx - 64)}" y="${_fmt(cy - bezelR - 106)}" width="128" height="62" rx="18" fill="$white"/>
  <g transform="rotate(-42 ${_fmt(cx)} ${_fmt(cy)})">
    <rect x="${_fmt(cx - 23)}" y="${_fmt(cy - bezelR - 44)}" width="46" height="62" rx="5" fill="$green"/>
    <rect x="${_fmt(cx - 47)}" y="${_fmt(cy - bezelR - 88)}" width="94" height="52" rx="15" fill="$white"/>
  </g>
  <g transform="rotate(42 ${_fmt(cx)} ${_fmt(cy)})">
    <rect x="${_fmt(cx - 23)}" y="${_fmt(cy - bezelR - 44)}" width="46" height="62" rx="5" fill="$green"/>
    <rect x="${_fmt(cx - 47)}" y="${_fmt(cy - bezelR - 88)}" width="94" height="52" rx="15" fill="$white"/>
  </g>
  <circle cx="${_fmt(cx)}" cy="${_fmt(cy)}" r="${_fmt(bezelR)}" fill="$white"/>
  <circle cx="${_fmt(cx)}" cy="${_fmt(cy)}" r="${_fmt(greenR)}" fill="$green"/>
  <circle cx="${_fmt(cx)}" cy="${_fmt(cy)}" r="${_fmt(dialR)}" fill="$asphalt"/>
${ticksBuffer.toString()}  <rect x="${_fmt(cx - 152)}" y="${_fmt(cy - 152)}" width="304" height="304" rx="28" fill="$amber" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})"/>
  <rect x="${_fmt(cx - 134)}" y="${_fmt(cy - 134)}" width="268" height="268" rx="19" fill="none" stroke="$asphalt" stroke-width="9.5" transform="rotate(45 ${_fmt(cx)} ${_fmt(cy)})"/>
  <g clip-path="url(#road-clip)">
    <path d="$sCurveD" fill="none" stroke="$asphalt" stroke-width="74" stroke-linecap="butt" stroke-linejoin="round"/>
  </g>
  <g clip-path="url(#dash-clip)">
${dashesBuffer.toString()}  </g>
</svg>
''';
}
