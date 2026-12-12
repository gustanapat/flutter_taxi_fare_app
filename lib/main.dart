import 'package:material_ui/material_ui.dart';

import 'taxi_design.dart';
import 'views/splash_screen_ui.dart';

void main() {
  runApp(const FlutterTaxiFareApp());
}

class FlutterTaxiFareApp extends StatelessWidget {
  const FlutterTaxiFareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taxi Fare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: taxiYellow),
        scaffoldBackgroundColor: taxiBackground,
        fontFamily: 'Prompt',
      ),
      home: const SplashScreenUi(),
    );
  }
}
