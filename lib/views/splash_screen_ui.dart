import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../taxi_design.dart';
import 'taxi_fare_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  late final Timer _splashTimer;

  @override
  void initState() {
    super.initState();
    _splashTimer = Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const TaxiFareUi()),
      );
    });
  }

  @override
  void dispose() {
    _splashTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const titleColor = Color(0xFF59B4F5);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                  minWidth: constraints.maxWidth,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 148, 16, 152),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(taxiImage, width: 200, height: 200),
                          const SizedBox(height: 24),
                          const Text(
                            'Taxi Fare Calculator',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: titleColor,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'คำนวณค่าโดยสารแท็กซี่',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: titleColor, fontSize: 16),
                          ),
                          const SizedBox(height: 24),
                          const SizedBox.square(
                            dimension: 36,
                            child: CircularProgressIndicator(
                              color: taxiYellow,
                              strokeWidth: 3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 20,
                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 49,
                            backgroundColor: Color(0xFFE2DFE2),
                            foregroundImage: AssetImage(
                              'assets/images/developer.png',
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'พัฒนาโดย\n6952D10008 ธนภัทร ศรีระบาย',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
