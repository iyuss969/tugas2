import 'package:flutter/material.dart';
import 'package:iyusssss_topup/pages/game_selection.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: GameSelectionPage()));

class TopUpApp extends StatelessWidget {
  const TopUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.orangeAccent,
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const GameSelectionPage(),
    );
  }
}
