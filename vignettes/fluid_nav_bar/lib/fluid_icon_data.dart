import 'dart:ui' as ui;
import 'dart:math' as math;

import 'package:flutter/material.dart';

class FluidFillIconData {
  final List<ui.Path> paths;
  FluidFillIconData(this.paths);
}

class FluidFillIcons {
  static final platform = FluidFillIconData([
    ui.Path()..moveTo(0, -6)..lineTo(10, -6),
    ui.Path()..moveTo(5, 0)..lineTo(-5, 0),
    ui.Path()..moveTo(-10, 6)..lineTo(0, 6),
  ]);
  static final window = FluidFillIconData([
    ui.Path()..addRRect(RRect.fromLTRBXY(-12, -12, -2, -2, 2, 2)),
    ui.Path()..addRRect(RRect.fromLTRBXY(2, -12, 12, -2, 2, 2)),
    ui.Path()..addRRect(RRect.fromLTRBXY(-12, 2, -2, 12, 2, 2)),
    ui.Path()..addRRect(RRect.fromLTRBXY(2, 2, 12, 12, 2, 2)),
  ]);
  static final arrow = FluidFillIconData([
    ui.Path()..moveTo(-10, 6)..lineTo(10, 6)..moveTo(10, 6)..lineTo(3, 0)..moveTo(10, 6)..lineTo(3, 12),
    ui.Path()..moveTo(10, -6)..lineTo(-10, -6)..moveTo(-10, -6)..lineTo(-3, 0)..moveTo(-10, -6)..lineTo(-3, -12),
  ]);
  static final user = FluidFillIconData([
    ui.Path()..arcTo(Rect.fromLTRB(-5, -16, 5, -6), 0, 1.9 * math.pi, true),
    ui.Path()..arcTo(Rect.fromLTRB(-10, 0, 10, 20), 0, -1.0 * math.pi, true),
  ]);
  static final home = FluidFillIconData([
    ui.Path()..addRRect(RRect.fromLTRBXY(-10, -2, 10, 10, 2, 2)),
    ui.Path()..moveTo(-14, -2)..lineTo(14, -2)..lineTo(0, -16)..close(),
  ]);

  // SoulChord tabs: Song, Home, Numerology, Product Info
  // Placeholder icons - will be replaced with actual designs

  /// Song tab - musical note shape
  static final song = FluidFillIconData([
    // Note head (oval)
    ui.Path()..addOval(Rect.fromLTRB(-8, 2, 0, 10)),
    // Note stem and flag
    ui.Path()
      ..moveTo(0, 6)
      ..lineTo(0, -12)
      ..quadraticBezierTo(8, -10, 6, -4),
  ]);

  /// Numerology tab - infinity/mystical symbol
  static final numerology = FluidFillIconData([
    // Left loop of infinity
    ui.Path()..arcTo(Rect.fromLTRB(-14, -6, -2, 6), 0.5, 2.0 * math.pi, false),
    // Right loop of infinity
    ui.Path()..arcTo(Rect.fromLTRB(2, -6, 14, 6), 2.6, 2.0 * math.pi, false),
  ]);

  /// Product Info tab - box/package shape
  static final productInfo = FluidFillIconData([
    // Box body
    ui.Path()..addRRect(RRect.fromLTRBXY(-10, -4, 10, 10, 2, 2)),
    // Box lid/flaps
    ui.Path()
      ..moveTo(-10, -4)
      ..lineTo(-6, -10)
      ..lineTo(6, -10)
      ..lineTo(10, -4),
    // Center line on lid
    ui.Path()..moveTo(0, -10)..lineTo(0, -4),
  ]);
}

