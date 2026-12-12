import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../taxi_design.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  static const _fareBands = [
    (limit: 10.0, rate: 6.50),
    (limit: 20.0, rate: 7.00),
    (limit: 40.0, rate: 8.00),
    (limit: 60.0, rate: 8.50),
    (limit: 80.0, rate: 9.00),
    (limit: double.infinity, rate: 10.50),
  ];

  final _distanceController = TextEditingController();
  final _trafficController = TextEditingController();
  double _fare = 0;

  @override
  void dispose() {
    _distanceController.dispose();
    _trafficController.dispose();
    super.dispose();
  }

  void _calculateFare() {
    FocusScope.of(context).unfocus();
    final distanceText = _distanceController.text.trim();
    final trafficText = _trafficController.text.trim();

    if (distanceText.isEmpty || trafficText.isEmpty) {
      _showWarning('กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }

    final distance = double.tryParse(distanceText);
    final trafficMinutes = double.tryParse(trafficText);
    if (distance == null ||
        !distance.isFinite ||
        distance <= 0 ||
        trafficMinutes == null ||
        !trafficMinutes.isFinite ||
        trafficMinutes < 0) {
      _showWarning('กรุณากรอกระยะทางและเวลารถติดให้ถูกต้อง');
      return;
    }

    var fare = 35.0 + trafficMinutes * 3;
    var lowerLimit = 1.0;
    for (final band in _fareBands) {
      if (distance <= lowerLimit) break;
      fare += (math.min(distance, band.limit) - lowerLimit) * band.rate;
      lowerLimit = band.limit;
    }

    if (!fare.isFinite || fare >= 1e21) {
      _showWarning('ระยะทางหรือเวลารถติดสูงเกินไป');
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    setState(() => _fare = fare);
  }

  void _clearFare() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).clearSnackBars();
    _distanceController.clear();
    _trafficController.clear();
    setState(() => _fare = 0);
  }

  void _showWarning(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFF44336),
          content: Row(
            children: [
              const Icon(Icons.warning_rounded, color: taxiYellow),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(fontFamily: 'Prompt'),
                ),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Taxi Fare'),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontFamily: 'Prompt',
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
        centerTitle: true,
        backgroundColor: taxiYellow,
        foregroundColor: Colors.white,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final sidePadding = constraints.maxWidth < 360 ? 24.0 : 40.0;

            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(sidePadding, 40, sidePadding, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset(taxiImage, width: 200, height: 200),
                      const SizedBox(height: 20),
                      const Text(
                        'คำนวณค่าโดยสารแท็กซี่',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _fareInput(
                        controller: _distanceController,
                        label: 'ระยะทาง (กิโลเมตร)',
                        icon: Icons.add_road,
                        iconColor: const Color(0xFF54806B),
                        hint: 'กรุณากรอกระยะทาง',
                        isLast: false,
                      ),
                      const SizedBox(height: 24),
                      _fareInput(
                        controller: _trafficController,
                        label: 'เวลารถติด (นาที)',
                        icon: Icons.access_alarm,
                        iconColor: const Color(0xFFE05252),
                        hint: 'กรุณากรอกเวลารถติด',
                        isLast: true,
                      ),
                      const SizedBox(height: 30),
                      FilledButton(
                        style: _buttonStyle(taxiYellow),
                        onPressed: _calculateFare,
                        child: const Text('คำนวณค่าโดยสาร'),
                      ),
                      const SizedBox(height: 14),
                      FilledButton(
                        style: _buttonStyle(const Color(0xFF9E9E9E)),
                        onPressed: _clearFare,
                        child: const Text('ยกเลิก'),
                      ),
                      const SizedBox(height: 14),
                      _fareResult(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _fareInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color iconColor,
    required String hint,
    required bool isLast,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              const TextSpan(text: ' '),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Icon(icon, size: 18, color: iconColor),
              ),
            ],
          ),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction:
                isLast ? TextInputAction.done : TextInputAction.next,
            onSubmitted: isLast ? (_) => _calculateFare() : null,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              hintText: hint,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 20,
              ),
              border: const OutlineInputBorder(),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF9E9E9E)),
              ),
            ),
          ),
        ),
      ],
    );
  }

  ButtonStyle _buttonStyle(Color backgroundColor) {
    return FilledButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: Colors.white,
      minimumSize: const Size.fromHeight(50),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      textStyle: const TextStyle(
        fontFamily: 'Prompt',
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _fareResult() {
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFFFECB3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
          child: Column(
            children: [
              const Text('ค่าโดยสารแท็กซี่', style: TextStyle(fontSize: 16)),
              Text(
                _fare.toStringAsFixed(2),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFF44336),
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text('บาท', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
