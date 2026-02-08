import 'package:flutter/material.dart';

/// Extension for Color class to provide utility methods
extension ColorExtension on Color {
  /// Convert color to hex string
  String toHex({bool includeAlpha = false}) {
    if (includeAlpha) {
      return '#${alpha.toRadixString(16).padLeft(2, '0')}'
              '${red.toRadixString(16).padLeft(2, '0')}'
              '${green.toRadixString(16).padLeft(2, '0')}'
              '${blue.toRadixString(16).padLeft(2, '0')}'
          .toUpperCase();
    }
    return '#${red.toRadixString(16).padLeft(2, '0')}'
            '${green.toRadixString(16).padLeft(2, '0')}'
            '${blue.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }

  /// Darken the color by a percentage (0.0 to 1.0)
  Color darken([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final darkened = hsl.withLightness(
      (hsl.lightness - amount).clamp(0.0, 1.0),
    );
    return darkened.toColor();
  }

  /// Lighten the color by a percentage (0.0 to 1.0)
  Color lighten([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final lightened = hsl.withLightness(
      (hsl.lightness + amount).clamp(0.0, 1.0),
    );
    return lightened.toColor();
  }

  /// Get the complementary color
  Color get complementary {
    final hsl = HSLColor.fromColor(this);
    final complementaryHue = (hsl.hue + 180) % 360;
    return hsl.withHue(complementaryHue).toColor();
  }

  /// Check if the color is dark
  bool get isDark {
    return computeLuminance() < 0.5;
  }

  /// Check if the color is light
  bool get isLight {
    return !isDark;
  }

  /// Get contrasting text color (black or white)
  Color get contrastingTextColor {
    return isDark ? Colors.white : Colors.black;
  }

  /// Adjust the opacity of the color
  Color withOpacityFactor(double opacity) {
    assert(opacity >= 0 && opacity <= 1);
    return withOpacity(opacity);
  }

  /// Mix this color with another color
  Color mix(Color other, [double amount = 0.5]) {
    assert(amount >= 0 && amount <= 1);
    final r = (red + (other.red - red) * amount).round();
    final g = (green + (other.green - green) * amount).round();
    final b = (blue + (other.blue - blue) * amount).round();
    final a = (alpha + (other.alpha - alpha) * amount).round();
    return Color.fromARGB(a, r, g, b);
  }

  /// Get a Material Design color swatch from this color
  MaterialColor toMaterialColor() {
    final color = this;
    return MaterialColor(color.value, {
      50: lighten(0.5),
      100: lighten(0.4),
      200: lighten(0.3),
      300: lighten(0.2),
      400: lighten(0.1),
      500: color,
      600: darken(0.1),
      700: darken(0.2),
      800: darken(0.3),
      900: darken(0.4),
    });
  }
}

/// Extension for String to convert hex strings to Color
extension HexColorExtension on String {
  /// Convert hex string to Color
  /// Supports formats: #RGB, #ARGB, #RRGGBB, #AARRGGBB
  Color toColor() {
    String hexColor = replaceAll('#', '');

    if (hexColor.length == 3) {
      // RGB format
      hexColor = hexColor.split('').map((c) => c + c).join();
    }

    if (hexColor.length == 6) {
      // RRGGBB format
      hexColor = 'FF$hexColor';
    }

    if (hexColor.length == 8) {
      // AARRGGBB format
      return Color(int.parse(hexColor, radix: 16));
    }

    throw FormatException('Invalid hex color format: $this');
  }

  /// Try to convert hex string to Color, returns null if invalid
  Color? tryToColor() {
    try {
      return toColor();
    } catch (e) {
      return null;
    }
  }
}

/// Extension for String to get Color by name
extension ColorNameExtension on String {
  /// Get color by name (case-insensitive)
  /// Example: "red".colorByName => Colors.red
  Color? get colorByName {
    final colorName = toLowerCase().trim();
    if (colorName.isEmpty) {
      return null;
    }

    final colorMap = <String, Color>{
      // Basic colors
      'red': Colors.red,
      'pink': Colors.pink,
      'purple': Colors.purple,
      'deeppurple': Colors.deepPurple,
      'deep purple': Colors.deepPurple,
      'indigo': Colors.indigo,
      'blue': Colors.blue,
      'lightblue': Colors.lightBlue,
      'light blue': Colors.lightBlue,
      'cyan': Colors.cyan,
      'teal': Colors.teal,
      'green': Colors.green,
      'lightgreen': Colors.lightGreen,
      'light green': Colors.lightGreen,
      'lime': Colors.lime,
      'yellow': Colors.yellow,
      'amber': Colors.amber,
      'orange': Colors.orange,
      'deeporange': Colors.deepOrange,
      'deep orange': Colors.deepOrange,
      'brown': Colors.brown,
      'grey': Colors.grey,
      'gray': Colors.grey,
      'bluegrey': Colors.blueGrey,
      'blue grey': Colors.blueGrey,
      'bluegray': Colors.blueGrey,
      'blue gray': Colors.blueGrey,

      // Extra named colors
      'ecru': const Color(0xFFC2B280),

      // Accent colors
      'redaccent': Colors.redAccent,
      'red accent': Colors.redAccent,
      'pinkaccent': Colors.pinkAccent,
      'pink accent': Colors.pinkAccent,
      'purpleaccent': Colors.purpleAccent,
      'purple accent': Colors.purpleAccent,
      'deeppurpleaccent': Colors.deepPurpleAccent,
      'deep purple accent': Colors.deepPurpleAccent,
      'indigoaccent': Colors.indigoAccent,
      'indigo accent': Colors.indigoAccent,
      'blueaccent': Colors.blueAccent,
      'blue accent': Colors.blueAccent,
      'lightblueaccent': Colors.lightBlueAccent,
      'light blue accent': Colors.lightBlueAccent,
      'cyanaccent': Colors.cyanAccent,
      'cyan accent': Colors.cyanAccent,
      'tealaccent': Colors.tealAccent,
      'teal accent': Colors.tealAccent,
      'greenaccent': Colors.greenAccent,
      'green accent': Colors.greenAccent,
      'lightgreenaccent': Colors.lightGreenAccent,
      'light green accent': Colors.lightGreenAccent,
      'limeaccent': Colors.limeAccent,
      'lime accent': Colors.limeAccent,
      'yellowaccent': Colors.yellowAccent,
      'yellow accent': Colors.yellowAccent,
      'amberaccent': Colors.amberAccent,
      'amber accent': Colors.amberAccent,
      'orangeaccent': Colors.orangeAccent,
      'orange accent': Colors.orangeAccent,
      'deeporangeaccent': Colors.deepOrangeAccent,
      'deep orange accent': Colors.deepOrangeAccent,

      // Special colors
      'black': Colors.black,
      'white': Colors.white,
      'transparent': Colors.transparent,

      // Common shades
      'black87': Colors.black87,
      'black54': Colors.black54,
      'black45': Colors.black45,
      'black38': Colors.black38,
      'black26': Colors.black26,
      'black12': Colors.black12,
      'white70': Colors.white70,
      'white60': Colors.white60,
      'white54': Colors.white54,
      'white38': Colors.white38,
      'white30': Colors.white30,
      'white24': Colors.white24,
      'white12': Colors.white12,
      'white10': Colors.white10,
    };

    Color? resolveName(String name) {
      final direct = colorMap[name];
      if (direct != null) {
        return direct;
      }
      final compact = name.replaceAll(RegExp(r'[^a-z0-9]'), '');
      return colorMap[compact];
    }

    // Hex support (#RGB, #ARGB, #RRGGBB, #AARRGGBB)
    if (colorName.startsWith('#') ||
        RegExp(r'^[0-9a-f]{3,8}$').hasMatch(colorName)) {
      try {
        return colorName.startsWith('#')
            ? colorName.toColor()
            : '#$colorName'.toColor();
      } catch (_) {
        // ignore and fallback to name parsing
      }
    }

    // Support composite names like "ecru / black"
    final parts = colorName.split(RegExp(r'[/,|]+'));
    for (final part in parts) {
      final trimmed = part.trim();
      if (trimmed.isEmpty) {
        continue;
      }
      final resolved = resolveName(trimmed);
      if (resolved != null) {
        return resolved;
      }
    }

    return resolveName(colorName);
  }

  /// Get color by name or return default color if not found
  Color colorByNameOr(Color defaultColor) {
    return colorByName ?? defaultColor;
  }

  /// Get color by name or throw exception if not found
  Color get colorByNameStrict {
    final color = colorByName;
    if (color == null) {
      throw ArgumentError('Color "$this" not found');
    }
    return color;
  }
}
