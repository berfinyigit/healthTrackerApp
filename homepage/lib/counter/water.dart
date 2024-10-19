/*
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'dart:math' as math;
import 'package:homepage/graphs/bar_chart_sample1.dart'; // Update with the correct path

class CircleProgressPainter extends CustomPainter {
  final double water;
  final double recommendedIntake;

  CircleProgressPainter({required this.water, required this.recommendedIntake});

  @override
  void paint(Canvas canvas, Size size) {
    Paint bgCirclePaint = Paint()
      ..color = Colors.grey.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    Paint progressCirclePaint = Paint()
      ..color = Colors.orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    double progress = water / recommendedIntake;
    double progressAngle = 2 * math.pi * progress;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 4;

    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);

    TextSpan span = TextSpan(
      style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold, fontSize: 22),
      text: '${water.toStringAsFixed(0)} ml',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));

    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black38, fontSize: 14,fontWeight: FontWeight.bold, fontFamily: 'Arial'),
      text: 'The recommended daily water intake for you is ${recommendedIntake.toStringAsFixed(0)} ml.',
    );
    TextPainter infoTp = TextPainter(text: infoSpan, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    infoTp.layout(maxWidth: size.width - 40); // 40 is the padding
    infoTp.paint(canvas, Offset(center.dx - infoTp.width / 2, center.dy + radius + 40)); // 20 is the margin
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class WaterPage extends StatefulWidget {
  const WaterPage({Key? key}) : super(key: key);

  @override
  _WaterPageState createState() => _WaterPageState();
}

class _WaterPageState extends State<WaterPage> {
  int water = 0;
  double recommendedIntake = 0;
  bool showCongratulations = false;
  final AuthService _authService = AuthService();
  int sleep = 0;

  @override
  void initState() {
    super.initState();
    _calculateRecommendedIntake();
    _loadWaterAmount();
    _checkAndResetWater();
    _loadSleepAmount();
  }

  void _calculateRecommendedIntake() async {
    String? weightData = await _authService.getUserWeight();
    double weight = double.tryParse(weightData ?? '') ?? 0;
    setState(() {
      recommendedIntake = weight * 0.033 * 1000;
    });
    _checkShowCongratulations(water.toDouble());
  }

  void _loadWaterAmount() async {
    int? savedWater = await _authService.getUserWaterAmount();
    if (savedWater != null) {
      setState(() {
        water = savedWater;
      });
    }
    _checkShowCongratulations(water.toDouble());
  }

  void _increaseWater() {
    setState(() {
      water += 200;
      _checkShowCongratulations(water.toDouble());
      _authService.updateUserWaterAmount(water);
      BarChartSample1();
    });
  }

  void _decreaseWater() {
    setState(() {
      if (water >= 200) {
        water -= 200;
        _checkShowCongratulations(water.toDouble());
        _authService.updateUserWaterAmount(water);
        BarChartSample1();
      }
    });
  }

  void _checkShowCongratulations(double currentWater) {
    setState(() {
      showCongratulations = currentWater >= recommendedIntake;
    });
  }

  void _loadSleepAmount() async {
    int? savedSleep = await _authService.getUserSleepAmount();
    if (savedSleep != null) {
      setState(() {
        sleep = savedSleep;
      });
    }
  }
    

  Future<void> _checkAndResetWater() async {
    String? lastResetDate = await _authService.getLastResetDate();
    DateTime now = DateTime.now();
    DateTime lastResetDateTime = lastResetDate != null ? DateTime.parse(lastResetDate) : now.subtract(Duration(days: 1));

    if (now.day != lastResetDateTime.day) {
      _authService.updateTracker(lastResetDateTime, water, sleep);
      _resetWater();
      _authService.updateLastResetDate(now);
    }
  }

  Future<void> _resetWater() async {
    setState(() {
      water = 0;
    });
    _authService.updateUserWaterAmount(0);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: ListView(
        //crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 300,
            child: BarChartSample1(), // Place the BarChartSample1 here
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 30.0, 25.0, 20.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w900,
                      color: water == 0 ? Colors.grey : Colors.orange[800],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    height: 250,
                    child: CustomPaint(
                      painter: CircleProgressPainter(water: water.toDouble(), recommendedIntake: recommendedIntake),
                    ),
                  ),
                  const SizedBox(height: 75),
                  if (showCongratulations)
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      decoration: BoxDecoration(
                        color: Colors.orange[600],
                        borderRadius: BorderRadius.circular(40),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: const Text(
                        'You have drunk enough water today!',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontFamily: 'Arial'
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: _decreaseWater,
                            color: Colors.orange[800],
                            iconSize: 40,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: _increaseWater,
                            color: Colors.orange[800],
                            iconSize: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
*/


import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'dart:math' as math;
import 'package:homepage/graphs/bar_chart_sample1.dart';

class CircleProgressPainter extends CustomPainter {
  final double water;
  final double recommendedIntake;

  CircleProgressPainter({required this.water, required this.recommendedIntake});

  @override
  void paint(Canvas canvas, Size size) {
    Paint bgCirclePaint = Paint()
      ..color = Colors.orange.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 15;

    Paint progressCirclePaint = Paint()
      ..color = Colors.orange[600]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20;

    double progress = water / recommendedIntake;
    double progressAngle = 2 * math.pi * progress;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 4;

    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);

    TextSpan span = TextSpan(
      style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold, fontSize: 22),
      text: '${water.toStringAsFixed(0)} ml',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));

    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black45, fontSize: 15,fontWeight: FontWeight.bold, fontFamily: 'Arial'),
      text: 'The recommended daily water intake for you is ${recommendedIntake.toStringAsFixed(0)} ml.',
    );
    TextPainter infoTp = TextPainter(text: infoSpan, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    infoTp.layout(maxWidth: size.width - 40); // 40 is the padding
    infoTp.paint(canvas, Offset(center.dx - infoTp.width / 2, center.dy + radius + 40)); // 20 is the margin
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class WaterPage extends StatefulWidget {
  const WaterPage({Key? key}) : super(key: key);

  @override
  _WaterPageState createState() => _WaterPageState();
}

class _WaterPageState extends State<WaterPage> {
  int water = 0;
  double recommendedIntake = 1;
  bool showCongratulations = false;
  final AuthService _authService = AuthService();
  

  @override
  void initState() {
    super.initState();
    _loadRecommendedWater();
    _checkShowCongratulations(water.toDouble());
    _loadWaterAmount();

  }


  void _loadWaterAmount() async {
    int? savedWater = await _authService.getUserWaterAmount();
    if (savedWater != null) {
      setState(() {
        water = savedWater;
      });
    }
    _checkShowCongratulations(water.toDouble());
  }

 void _loadRecommendedWater() async {
  double? recommendedWater = await _authService.getUserRecommendedWater();
  if (recommendedWater != null) {
    setState(() {
      recommendedIntake = recommendedWater;
    });
  }
 } 


  void _increaseWater() {
    setState(() {
      water += 200;
      _checkShowCongratulations(water.toDouble());
      _authService.updateUserWaterAmount(water);
     
    });
  }

  void _decreaseWater() {
    setState(() {
      if (water >= 200) {
        water -= 200;
        _checkShowCongratulations(water.toDouble());
        _authService.updateUserWaterAmount(water);
        
      }
    });
  }

  void _checkShowCongratulations(double currentWater) {
    setState(() {
      showCongratulations = currentWater >= recommendedIntake;
    });
  }


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: ListView(
        //crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 300,
            child: BarChartSample1(), // Place the BarChartSample1 here
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 30.0, 25.0, 20.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w900,
                      color: water == 0 ? Colors.grey : Colors.orange[800],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    height: 250,
                    child: CustomPaint(
                      painter: CircleProgressPainter(water: water.toDouble(), recommendedIntake: recommendedIntake),
                    ),
                  ),
                  const SizedBox(height: 75),
                  if (showCongratulations)
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      decoration: BoxDecoration(
                        color: Colors.orange[600],
                        borderRadius: BorderRadius.circular(40),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: const Text(
                        'You have drunk enough water today!',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontFamily: 'Arial'
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: _decreaseWater,
                            color: Colors.orange[800],
                            iconSize: 40,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: _increaseWater,
                            color: Colors.orange[800],
                            iconSize: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
