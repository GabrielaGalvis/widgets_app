import 'package:flutter/material.dart';

final colors = <Color>[
  Colors.red,
  Colors.yellow,
  Colors.teal,
  Colors.orange,
  Colors.pink,
  Colors.purpleAccent,
  Colors.blue,
  Colors.green,
];

class AppTheme {
  final int colorIndex;

  AppTheme({required this.colorIndex})
    : assert(colorIndex >= 0, 'Selected color must be greater or equal than 0'),
      assert(
        colorIndex < colors.length,
        'Selected color must be less or equal than ${colors.length - 1}',
      );

  ThemeData getTheme() => ThemeData(
    colorSchemeSeed: colors[colorIndex],
    appBarTheme: AppBarTheme(centerTitle: true),
  );
}
