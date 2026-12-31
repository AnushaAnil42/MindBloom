import 'dart:ui' as ui;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';

Future<File> captureImage( GlobalKey shareKey) async {
  final boundary = shareKey.currentContext!
      .findRenderObject() as RenderRepaintBoundary;

  final image = await boundary.toImage(pixelRatio: 3.0);

  final byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);

  final bytes = byteData!.buffer.asUint8List();

  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/quote.png');

  await file.writeAsBytes(bytes);
  return file;
}