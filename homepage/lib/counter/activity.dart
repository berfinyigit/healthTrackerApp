import 'package:flutter/material.dart';
import 'package:homepage/graphs/bar_chart_sample3.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'dart:math' as math;

class CircleProgressPainter extends CustomPainter {
  final double steps;
  final double recommendedIntake;

  CircleProgressPainter({required this.steps, required this.recommendedIntake});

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

    double progress = steps / recommendedIntake;
    double progressAngle = 2 * math.pi * progress;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 2;

    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);

    TextSpan span = TextSpan(
      style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold, fontSize: 22),
      text: '${steps.toStringAsFixed(0)} steps',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));

    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black45, fontWeight: FontWeight.bold, fontSize: 15),
      text: 'The recommended daily step count for you is ${recommendedIntake.toStringAsFixed(0)} steps.',
    );
    TextPainter infoTp = TextPainter(text: infoSpan, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    infoTp.layout(maxWidth: size.width - 40);
    infoTp.paint(canvas, Offset(center.dx - infoTp.width / 2, center.dy + radius + 40)); 
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class SecondCircleProgressPainter extends CustomPainter {
  final double caloriesLost;

  SecondCircleProgressPainter({required this.caloriesLost});

  @override
  void paint(Canvas canvas, Size size) {
    Paint bgCirclePaint = Paint()
      ..color = Colors.orange.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    Paint progressCirclePaint = Paint()
      ..color = Colors.orange[800]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 13;


    double progress = caloriesLost / 500;
    double progressAngle = 2 * math.pi * progress;

    double radius = size.width / 4;
    Offset center = Offset(size.width / 2 , size.height / 2);



    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);

    TextSpan span = TextSpan(
      style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold, fontSize: 14),
      text: '${caloriesLost.toStringAsFixed(0)} calorie',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));

    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black45, fontWeight: FontWeight.bold, fontSize: 15),
      text: '${caloriesLost.toStringAsFixed(0)} calories burned.',
    );
    TextPainter infoTp = TextPainter(text: infoSpan, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    infoTp.layout(maxWidth: size.width - 40); 
    infoTp.paint(canvas, Offset(center.dx - infoTp.width / 2, center.dy + radius + 40)); 
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}



class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  _ActivityPageState createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  int steps = 0;
  int calories=0;
  int caloriesLost=0;
  int lost=0;
  int calorie=0;
  //double vki=0;
  double recommendedIntake = 10000;
  bool showCongratulations = false;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadRecommendedSteps();
    _checkShowCongratulations(steps.toDouble());
    _loadCaloriesLostAmount();
    _loadStepsAmount();
    _loadCaloriesAmount();
    _calculateRecommendedIntake();
    
  }

  void _calculateRecommendedIntake() async {
    String? weightData = await _authService.getUserWeight();
    double weight = double.tryParse(weightData ?? '') ?? 0;
 
    setState(() {
      if (weight>=1 && weight<=40){
        lost=27;
      }else if(weight>40 && weight<=50){
        lost=32;
      }else if(weight>50 && weight<=60){
        lost=36;
      }else if(weight>60 && weight<=70){
        lost=40;
      }else if(weight>70 && weight<=80){
        lost=44;
      }else if(weight>80 && weight<=90){
        lost=48;    
      }else if(weight>65){
        lost=52;
      } 
       
        

    });
  }
  

  void _loadCaloriesLostAmount() async {
    int? savedCaloriesLost = await _authService.getUserLostCaloriesAmount();
    if (savedCaloriesLost != null) {
      setState(() {
        caloriesLost = savedCaloriesLost;
      });
    }
  }  



  void _loadCaloriesAmount() async {
    int? savedCalories = await _authService.getUserCaloriesAmount();
    if (savedCalories != null) {
      setState(() {
        calories = savedCalories;
      });
    }
  }  

  void _loadStepsAmount() async {
    int? savedSteps = await _authService.getUserStepsAmount();
    if (savedSteps != null) {
      setState(() {
        steps = savedSteps;
      });
    }
  }    
 

 void _loadRecommendedSteps() async {
  double? recommendedSteps = await _authService.getUserRecommendedSteps();
  if (recommendedSteps != null) {
    setState(() {
      recommendedIntake = recommendedSteps;
    });
  }
 } 

  void _increaseSteps() {
    setState(() {
      steps += 1000;
      _checkShowCongratulations(steps.toDouble());
      _authService.updateUserStepsAmount(steps);
      caloriesLost += lost;
      _authService.updateUserLostCaloriesAmount(caloriesLost);
      calories -= lost;
      _authService.updateUserCaloriesAmount(calories);
    });
  }

  void _decreaseSteps() {
    setState(() {
      if (steps >= 1000) {
      steps -= 1000;
      _checkShowCongratulations(steps.toDouble());
      _authService.updateUserStepsAmount(steps);
      caloriesLost -= lost;
      _authService.updateUserLostCaloriesAmount(caloriesLost);
      calories += lost;
      _authService.updateUserCaloriesAmount(calories);
      }
    });
  }

  void _checkShowCongratulations(double currentSteps) {
    setState(() {
      showCongratulations = currentSteps >= recommendedIntake;
    });
  }

 @override
 Widget build(BuildContext context) {
    return CustomScaffold(
      child:  ListView(
        //crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 300,
            child: BarChartSample3(), 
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
                      color: steps == 0 ? Colors.grey : Colors.orange[800],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          height: 250,
                          child: CustomPaint(
                            painter: CircleProgressPainter(
                              steps: steps.toDouble(),
                              recommendedIntake: recommendedIntake,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          height: 250,
                          child: CustomPaint(
                            painter: SecondCircleProgressPainter(
                              caloriesLost: caloriesLost.toDouble(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                  if (showCongratulations)
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      decoration: BoxDecoration(
                        color: Colors.amber[700],
                        borderRadius: BorderRadius.circular(40),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: const Text(
                        'You have reached the daily recommended step count!',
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
                            onPressed: _decreaseSteps,
                            color: Colors.orange[800],
                            iconSize: 40,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: _increaseSteps,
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




