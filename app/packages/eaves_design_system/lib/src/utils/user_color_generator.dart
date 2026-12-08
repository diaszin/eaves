import 'package:flutter/painting.dart';

/// Gera uma cor determinística para um usuário (banner e avatar).
///
/// Porte fiel de `src/shared/user-color-generator.ts` do app React Native:
/// hash FNV-1a (UTF-8) do id, matiz deslocado em ±40° a partir de `#2563EB`,
/// saturação 0,70–0,76 e luminosidade 0,27–0,29. A aritmética é feita em
/// 32 bits de forma segura também no web.
final class UserColorGenerator {
  const UserColorGenerator._();

  /// Cor base de onde o matiz é derivado.
  static const String baseHex = '#2563EB';

  static const int _fnvOffsetBasis = 0x811c9dc5;
  static const int _fnvPrime = 0x01000193;
  static const int _mask32 = 0xFFFFFFFF;

  /// Cor em hexadecimal (`#rrggbb`) para [userId].
  static String generateHex(Object userId) {
    final hash = _hashUserId(userId.toString());
    final baseHue = _hueFromHex(baseHex);
    final hueOffset = (hash % 81) - 40;
    final saturation = 0.7 + ((hash >>> 8) % 7) / 100;
    final lightness = 0.27 + ((hash >>> 16) % 3) / 100;

    return _hslToHex((baseHue + hueOffset + 360) % 360, saturation, lightness);
  }

  /// Cor para [userId].
  static Color generate(Object userId) {
    final hex = generateHex(userId);
    return Color(0xFF000000 | int.parse(hex.substring(1), radix: 16));
  }

  static int _imul32(int a, int b) {
    final low = a * (b & 0xFFFF);
    final high = ((a * (b >>> 16)) & 0xFFFF) << 16;
    return (low + high) & _mask32;
  }

  static int _hashUserId(String value) {
    var hash = _fnvOffsetBasis;
    void hashByte(int byte) {
      hash = _imul32((hash ^ byte) & _mask32, _fnvPrime);
    }

    final units = value.codeUnits;
    for (var index = 0; index < units.length; index++) {
      var codePoint = units[index];

      if (codePoint >= 0xd800 && codePoint <= 0xdbff) {
        final next = index + 1 < units.length ? units[index + 1] : -1;
        if (next >= 0xdc00 && next <= 0xdfff) {
          codePoint = 0x10000 + ((codePoint - 0xd800) << 10) + (next - 0xdc00);
          index++;
        } else {
          codePoint = 0xfffd;
        }
      } else if (codePoint >= 0xdc00 && codePoint <= 0xdfff) {
        codePoint = 0xfffd;
      }

      if (codePoint <= 0x7f) {
        hashByte(codePoint);
      } else if (codePoint <= 0x7ff) {
        hashByte(0xc0 | (codePoint >> 6));
        hashByte(0x80 | (codePoint & 0x3f));
      } else if (codePoint <= 0xffff) {
        hashByte(0xe0 | (codePoint >> 12));
        hashByte(0x80 | ((codePoint >> 6) & 0x3f));
        hashByte(0x80 | (codePoint & 0x3f));
      } else {
        hashByte(0xf0 | (codePoint >> 18));
        hashByte(0x80 | ((codePoint >> 12) & 0x3f));
        hashByte(0x80 | ((codePoint >> 6) & 0x3f));
        hashByte(0x80 | (codePoint & 0x3f));
      }
    }

    return hash;
  }

  static double _hueFromHex(String color) {
    final red = int.parse(color.substring(1, 3), radix: 16) / 255;
    final green = int.parse(color.substring(3, 5), radix: 16) / 255;
    final blue = int.parse(color.substring(5, 7), radix: 16) / 255;
    final max = [red, green, blue].reduce((a, b) => a > b ? a : b);
    final min = [red, green, blue].reduce((a, b) => a < b ? a : b);
    final delta = max - min;

    if (delta == 0) return 0;

    double hue;
    if (max == red) {
      hue = ((green - blue) / delta).remainder(6);
    } else if (max == green) {
      hue = (blue - red) / delta + 2;
    } else {
      hue = (red - green) / delta + 4;
    }

    return ((hue * 60).remainder(360) + 360).remainder(360);
  }

  static String _hslToHex(double hue, double saturation, double lightness) {
    final chroma = (1 - (2 * lightness - 1).abs()) * saturation;
    final hueSegment = hue / 60;
    final secondary = chroma * (1 - ((hueSegment.remainder(2)) - 1).abs());
    final offset = lightness - chroma / 2;

    var red = 0.0;
    var green = 0.0;
    var blue = 0.0;

    if (hueSegment < 1) {
      red = chroma;
      green = secondary;
    } else if (hueSegment < 2) {
      red = secondary;
      green = chroma;
    } else if (hueSegment < 3) {
      green = chroma;
      blue = secondary;
    } else if (hueSegment < 4) {
      green = secondary;
      blue = chroma;
    } else if (hueSegment < 5) {
      red = secondary;
      blue = chroma;
    } else {
      red = chroma;
      blue = secondary;
    }

    String toHex(double channel) => _jsRound((channel + offset) * 255).toRadixString(16).padLeft(2, '0');

    return '#${toHex(red)}${toHex(green)}${toHex(blue)}';
  }

  /// `Math.round` do JavaScript (meio arredonda para +∞).
  static int _jsRound(double value) => (value + 0.5).floor();
}
