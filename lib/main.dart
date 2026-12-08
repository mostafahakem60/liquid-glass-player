import 'package:flutter/material.dart';
import 'package:liquid_glass_player/theme.dart';
import 'package:liquid_glass_player/screens/home_screen.dart';

void main() {
  runApp(const LiquidGlassPlayer());
}

class LiquidGlassPlayer extends StatelessWidget {
  const LiquidGlassPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liquid Glass Player',
      debugShowCheckedModeBanner: false,
      theme: liquidGlassTheme,
      home: const HomeScreen(),
    );
  }
}
