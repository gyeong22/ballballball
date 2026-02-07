import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:flutter/material.dart';

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;

Future<ui.Image> loadAndTrimPngAsset(String assetPath) async {
  final data = await rootBundle.load(assetPath);
  final bytes = data.buffer.asUint8List();

  final decoded = img.decodeImage(bytes);
  if (decoded == null) {
    throw Exception('Failed to decode image: $assetPath');
  }

  int minX = decoded.width;
  int minY = decoded.height;
  int maxX = -1;
  int maxY = -1;

  for (int y = 0; y < decoded.height; y++) {
    for (int x = 0; x < decoded.width; x++) {
      final pixel = decoded.getPixel(x, y);

      // ✅ getAlpha 대신: Pixel의 a(알파) 직접 읽기
      final int a = pixel.a.toInt(); // 0~255

      if (a != 0) {
        if (x < minX) minX = x;
        if (y < minY) minY = y;
        if (x > maxX) maxX = x;
        if (y > maxY) maxY = y;
      }
    }
  }

  // 전부 투명한 이미지면 원본 반환
  if (maxX < 0 || maxY < 0) {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    return frame.image;
  }

  final w = maxX - minX + 1;
  final h = maxY - minY + 1;

  final cropped = img.copyCrop(
    decoded,
    x: minX,
    y: minY,
    width: w,
    height: h,
  );

  final png = Uint8List.fromList(img.encodePng(cropped));

  final codec = await ui.instantiateImageCodec(png);
  final frame = await codec.getNextFrame();
  return frame.image;
}



class TrimmedAssetImage extends StatefulWidget {
  final String assetPath;
  final double width;
  final double height;
  final BoxFit fit;

  const TrimmedAssetImage({
    super.key,
    required this.assetPath,
    required this.width,
    required this.height,
    this.fit = BoxFit.contain,
  });

  @override
  State<TrimmedAssetImage> createState() => _TrimmedAssetImageState();
}

class _TrimmedAssetImageState extends State<TrimmedAssetImage> {
  static final Map<String, Future<ui.Image>> _cache = {};
  late final Future<ui.Image> _future;

  @override
  void initState() {
    super.initState();
    _future = _cache.putIfAbsent(
      widget.assetPath,
          () => loadAndTrimPngAsset(widget.assetPath),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ui.Image>(
      future: _future,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return SizedBox(
            width: widget.width,
            height: widget.height,
          );
        }
        return RawImage(
          image: snapshot.data!,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
        );
      },
    );
  }
}
