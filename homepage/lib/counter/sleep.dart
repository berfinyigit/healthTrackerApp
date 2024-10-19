import 'package:flutter/material.dart';
import 'package:homepage/graphs/bar_chart_sample2.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'dart:math' as math;

class CircleProgressPainter extends CustomPainter {
  final double sleep;
  final double recommendedIntake;

  CircleProgressPainter({required this.sleep, required this.recommendedIntake});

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

    double progress = sleep / recommendedIntake;
    double progressAngle = 2 * math.pi * progress;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 4;

    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);

    TextSpan span = TextSpan(
      style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold, fontSize: 22),
      text: '${sleep.toStringAsFixed(0)} hours',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));

    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black45, fontSize: 15,fontWeight: FontWeight.bold, fontFamily: 'Arial'),
      text: 'The recommended sleep duration for you is ${recommendedIntake.toStringAsFixed(0)} hours.',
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

class SleepPage extends StatefulWidget {
  const SleepPage({Key? key}) : super(key: key);

  @override
  _SleepPageState createState() => _SleepPageState();
}

class _SleepPageState extends State<SleepPage> {
  int sleep = 0;
  double recommendedIntake = 1;
  bool showCongratulations = false;
  final AuthService _authService = AuthService();
  int water = 0;


  @override
  void initState() {
    super.initState();
    _loadRecommendedSleep();
    _checkShowCongratulations(sleep.toDouble());
    _loadSleepAmount();
  }



  void _loadSleepAmount() async {
    int? savedSleep = await _authService.getUserSleepAmount();
    if (savedSleep != null) {
      setState(() {
        sleep = savedSleep;
      });
    }
      _checkShowCongratulations(sleep.toDouble());
  }

 void _loadRecommendedSleep() async {
  double? recommendedSleep = await _authService.getUserRecommendedSleep();
  if (recommendedSleep != null) {
    setState(() {
      recommendedIntake = recommendedSleep;
    });
  }
 } 




  void _increaseSleep() {
    setState(() {
      sleep += 1;
      _checkShowCongratulations(sleep.toDouble());
      _authService.updateUserSleepAmount(sleep);
      BarChartSample2();
    });
  }

  void _decreaseSleep() {
    setState(() {
      if (sleep >= 1) {
        sleep -= 1;
        _checkShowCongratulations(sleep.toDouble());
        _authService.updateUserSleepAmount(sleep);
        BarChartSample2();
      
      }
    });
  }

  void _checkShowCongratulations(double currentSleep) {
    setState(() {
      showCongratulations = currentSleep  >= recommendedIntake ;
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
            child: BarChartSample2(),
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
                      color: sleep == 0 ? Colors.grey : Colors.orange[800],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 250,
                    child: CustomPaint(
                      painter: CircleProgressPainter(sleep: sleep.toDouble(), recommendedIntake: recommendedIntake),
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
                        'You have slept enough today. Rise and shine!',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontFamily: 'Arial',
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
                            onPressed: _decreaseSleep,
                            color: Colors.orange[800],
                            iconSize: 40,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: _increaseSleep,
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
