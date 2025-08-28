import 'package:flutter/material.dart';

const Color _customColor = Color(0xFF10BB3E);

const List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.black,
  Colors.grey,
  Colors.white,
  Colors.yellow,
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 0})
    : assert(
        selectedColor >= 0 && selectedColor <= _colorThemes.length - 1,
        "Los colores están numerados del 0 al ${_colorThemes.length - 1}",
      );

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],
    );
  }
}
