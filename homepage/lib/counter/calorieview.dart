
import 'package:flutter/material.dart';
import 'package:homepage/counter/calorie.dart';
import 'package:homepage/graphs/bar_chart_sample4.dart';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'dart:math' as math;
import 'package:homepage/services/auth_service.dart';

class CircleProgressPainter extends CustomPainter {
  final double calories;
  final double recommendedIntake;

  CircleProgressPainter({required this.calories, required this.recommendedIntake});

  @override
  void paint(Canvas canvas, Size size) {
    Paint bgCirclePaint = Paint()
      ..color = Colors.orange.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 15;

    Paint progressCirclePaint = Paint()
      ..color =  Colors.orange[800]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20;

    double progress = calories / recommendedIntake;
    double progressAngle = 2 * math.pi * progress;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 2;

    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);

    TextSpan span = TextSpan(
      style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold, fontSize: 22),
      text: '${calories.toStringAsFixed(0)} calories',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));

    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black45, fontWeight: FontWeight.bold, fontSize: 14, fontFamily: 'Arial'),
      text: 'The recommended daily calories intake for you is ${recommendedIntake.toStringAsFixed(0)} kcal.',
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

class SecondCircleProgressPainter extends CustomPainter {
  final double caloriesTake;
  final double recommendedIntake;

  SecondCircleProgressPainter({required this.caloriesTake, required this.recommendedIntake});

  @override
  void paint(Canvas canvas, Size size) {
    Paint bgCirclePaint = Paint()
      ..color = Colors.orange.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    Paint progressCirclePaint = Paint()
      ..color =  Colors.orange[900]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;

    double progress = caloriesTake / recommendedIntake;
    double progressAngle = 2 * math.pi * progress;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 6;

    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);

   /* TextSpan span = TextSpan(
      style: TextStyle(color: Colors.grey[600], fontSize: 22),
      text: '${caloriesTake.toStringAsFixed(0)} ml',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));*/

    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black45, fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Arial'),
      text: '${caloriesTake.toStringAsFixed(0)} kcal taken.',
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

class ThirdCircleProgressPainter extends CustomPainter {
  final double caloriesLost;
  final double recommendedIntake;

  ThirdCircleProgressPainter({required this.caloriesLost, required this.recommendedIntake});

  @override
  void paint(Canvas canvas, Size size) {
    Paint bgCirclePaint = Paint()
      ..color = Colors.orange.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    Paint progressCirclePaint = Paint()
      ..color =  Colors.orange[900]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;

    double progress = caloriesLost / recommendedIntake;
    double progressAngle = 2 * math.pi * progress;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 6;

    canvas.drawCircle(center, radius, bgCirclePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, progressAngle, false, progressCirclePaint);
    /*
    TextSpan span = TextSpan(
      style: TextStyle(color: Colors.grey[600], fontSize: 22),
      text: '${caloriesLost.toStringAsFixed(0)} ml',
    );
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
    tp.layout(maxWidth: size.width - 40);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));
    */
    TextSpan infoSpan = TextSpan(
      style: TextStyle(color: Colors.black45, fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Arial'),
      text: ' ${caloriesLost.toStringAsFixed(0)} kcal burned.',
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

class ViewPage extends StatefulWidget {
  @override
  _ViewPageState createState() => _ViewPageState();
}

class _ViewPageState extends State<ViewPage> {
  int calories = 0;
  int caloriesLost = 0;
  int caloriesTake = 0;
  double recommendedIntake = 1;
  bool showCongratulations = false;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadRecommendedCalories() ;
    _checkShowCongratulations(calories.toDouble());
    _loadCaloriesAmount();
    _loadCaloriesTakeAmount();
    _loadCaloriesLostAmount();
  }

  double parseDouble(String? value) {
    return double.tryParse(value ?? '') ?? 0;
  }

 void _loadRecommendedCalories() async {
  double? recommendedCalories = await _authService.getUserRecommendedCalories();
  if (recommendedCalories != null) {
    setState(() {
      recommendedIntake = recommendedCalories;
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
    _checkShowCongratulations(calories.toDouble());
  }

  void _loadCaloriesTakeAmount() async {
    int? savedCaloriesTake = await _authService.getUserTakeCaloriesAmount();
    if (savedCaloriesTake != null) {
      setState(() {
        caloriesTake = savedCaloriesTake;
      });
    }
  }

   void _loadCaloriesLostAmount() async {
    int? savedCaloriesLost = await _authService.getUserLostCaloriesAmount();
    if (savedCaloriesLost != null) {
      setState(() {
        caloriesLost = savedCaloriesLost;
      });
    }
  }

  void _checkShowCongratulations(double currentCalories) {
    setState(() {
      showCongratulations = currentCalories > recommendedIntake;
    });
  }

  void _increaseCalories() {
    setState(() {
      caloriesTake += 200;
      //calories=caloriesTake-caloriesLost;
      calories+=200;
      _checkShowCongratulations(calories.toDouble());
      _authService.updateUserCaloriesAmount(calories);
      _authService.updateUserTakeCaloriesAmount(caloriesTake);
    });
  }

  void _decreaseCalories() {
    setState(() {
      if (calories >= 200) {
        caloriesTake -= 200;
        //calories=caloriesTake-caloriesLost;
        calories-=200;
        _checkShowCongratulations(calories.toDouble());
        _authService.updateUserCaloriesAmount(calories);
        _authService.updateUserTakeCaloriesAmount(caloriesTake);
      } else {
        caloriesTake =0;
        //calories=caloriesTake-caloriesLost;
        calories=0;
        _checkShowCongratulations(calories.toDouble());
        _authService.updateUserCaloriesAmount(calories);
        _authService.updateUserTakeCaloriesAmount(caloriesTake);
      }
    });
  }

  @override
 Widget build(BuildContext context) {
  return CustomScaffold(
    child: ListView(
      children: [
          Container(
            height: 300,
            child: BarChartSample4(), // Place the BarChartSample1 here
          ),        
        Container(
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
                      color: calories == 0 ? Colors.grey : Colors.orange[800],
                    ),
              ),
              const SizedBox(height: 20),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 250,
                child: Stack(
                  children: [
                    Positioned(
                      left: 5,
                      top: 0,
                      child: Container(
                        width: MediaQuery.of(context).size.width / 3,
                        height: 250,
                        child: CustomPaint(
                          painter: SecondCircleProgressPainter(
                            caloriesTake: caloriesTake.toDouble(),
                            recommendedIntake: recommendedIntake,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: MediaQuery.of(context).size.width *1.1/ 4,
                      top: 0,
                      child: Container(
                        width: MediaQuery.of(context).size.width / 3,
                        height: 250,
                        child: CustomPaint(
                          painter: CircleProgressPainter(
                            calories: calories.toDouble(),
                            recommendedIntake: recommendedIntake,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: MediaQuery.of(context).size.width *2 / 3.75,
                      top: 0,
                      child: Container(
                        width: MediaQuery.of(context).size.width / 3,
                        height: 250,
                        child: CustomPaint(
                          painter: ThirdCircleProgressPainter(
                            caloriesLost: caloriesLost.toDouble(),
                            recommendedIntake: recommendedIntake,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 100),
              if (showCongratulations)
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  decoration: BoxDecoration(
                    color: Colors.orange[600],
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: const Text(
                    'You have taken enough calories today!',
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
                              onPressed: _decreaseCalories,
                              color: Colors.orange[800],
                              iconSize: 40,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: _increaseCalories,
                              color: Colors.orange[800],
                              iconSize: 40,
                            ),
                          ),
                        ],
                      ),
                   ), 
              const SizedBox(height: 75),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.orange[600],
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Click the button for adding food',
                              hintStyle: TextStyle(color: Colors.white70,fontSize: 14.0,),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.search),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CaloriePage()),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 150),
            ], // Removed the trailing comma here
          ), // Removed the trailing comma here
        ),
      ], // Removed the trailing comma here
    ),
  );
 }


}