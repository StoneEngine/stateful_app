import 'package:flutter/material.dart';
import 'dart:math';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  late Color _currentColor;
  List<Color> _colors = [
    Colors.red,
    Colors.green,
    Colors.yellow,
    Colors.purple,
  ];
  Random _random = Random();

  @override
  void initState() {
    super.initState();
    _currentColor = Colors.blue;
  }

  void _changeColor() {
    setState(() {
      Color old = _currentColor;
      Color new_color = _colors[_random.nextInt(_colors.length)];
      if (new_color == old) {
        _changeColor();
      } else {
        _currentColor = new_color;
        print(_currentColor);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Container(
        alignment: Alignment.center,
        color: _currentColor,
        child: Text(
          'Tap me',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 30,
          ),
        ),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
      ),
    );
  }
}
