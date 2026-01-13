import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'dart:ui' as ui;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/quote.dart';

class QuoteCardService {
  Future<String> captureWidgetAsImage(
    GlobalKey key,
    Quote quote,
    String style,
  ) async {
    try {
      final RenderRepaintBoundary boundary =
          key.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getApplicationDocumentsDirectory();
      final file = File(
          '${directory.path}/quote_card_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(pngBytes);

      return file.path;
    } catch (e) {
      throw Exception('Failed to generate image: $e');
    }
  }

  Future<void> saveAndShareQuoteCard(String imagePath) async {
    final file = File(imagePath);
    if (await file.exists()) {
      await Share.shareXFiles([XFile(imagePath)], text: 'Quote Card');
    }
  }
}
