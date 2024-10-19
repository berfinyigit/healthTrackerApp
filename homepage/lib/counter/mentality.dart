import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:homepage/graphs/bar_chart_sample1.dart';
import 'package:homepage/graphs/bar_chart_sample2.dart';
import 'package:homepage/graphs/bar_chart_sample3.dart';
import 'package:homepage/graphs/bar_chart_sample4.dart';
import 'package:homepage/graphs/line_chart_sample1.dart';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MentalHealthPage extends StatefulWidget {
  const MentalHealthPage({super.key});

  @override
  _MentalHealthPageState createState() => _MentalHealthPageState();
}

class _MentalHealthPageState extends State<MentalHealthPage> {
  final AuthService _authService = AuthService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  int water = 0;
  int sleep = 0;
  int steps = 0;
  int calories = 0;
  int caloriesLost = 0;
  int caloriesTake = 0;
  double recommendedWater = 0;
  double recommendedSleep = 0;
  double recommendedSteps = 10000;
  double recommendedCalories = 0;
  int top = 0;
  int bottom = 0;
  int toplevel = 0;
  int bottomlevel = 0;
  String? userName;
  String statusMessage = '';
  String date = ' ';

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadDate();
    _loadSleepAmount();
    _loadWaterAmount();
    _loadStepsAmount();
    _loadCaloriesAmount();
    _loadTopAmount();
    _loadBottomAmount();
    _loadCaloriesTakeAmount();
    _loadCaloriesLostAmount();
    _loadRecommendedWater();
    _loadRecommendedSleep();
    _loadRecommendedCalories();
    _calculateRecommended();
  }

  Future<void> _loadUserData() async {
    String? name = await _authService.getUserName();
    if (name != null) {
      setState(() {
        userName = name;
      });
    }
  }

  void _loadSleepAmount() async {
    int? savedSleep = await _authService.getUserSleepAmount();
    if (savedSleep != null) {
      setState(() {
        sleep = savedSleep;
      });
    }
  }

  void _loadWaterAmount() async {
    int? savedWater = await _authService.getUserWaterAmount();
    if (savedWater != null) {
      setState(() {
        water = savedWater;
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

  void _loadCaloriesAmount() async {
    int? savedCalories = await _authService.getUserCaloriesAmount();
    if (savedCalories != null) {
      setState(() {
        calories = savedCalories;
      });
    }
  }

  void _loadTopAmount() async {
    int? savedTop = await _authService.getUserHeartUpper();
    if (savedTop != null) {
      setState(() {
        top = savedTop;
      });
    }
  }

  void _loadBottomAmount() async {
    int? savedBottom = await _authService.getUserHeartLower();
    if (savedBottom != null) {
      setState(() {
        bottom = savedBottom;
      });
    }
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

  void _loadDate() async {
    String? lastDate = await _authService.getLastResetDate();
    if (lastDate != null) {
      setState(() {
        date = lastDate;
      });
    }
  }

  void _loadRecommendedWater() async {
    double? savedrecommendedWater = await _authService.getUserRecommendedWater();
    if (savedrecommendedWater != null) {
      setState(() {
        recommendedWater = savedrecommendedWater;
      });
    }
  }

  void _loadRecommendedSleep() async {
    double? savedrecommendedSleep = await _authService.getUserRecommendedSleep();
    if (savedrecommendedSleep != null) {
      setState(() {
        recommendedSleep = savedrecommendedSleep;
      });
    }
  }

  void _loadRecommendedCalories() async {
    double? savedrecommendedCalories = await _authService.getUserRecommendedCalories();
    if (savedrecommendedCalories != null) {
      setState(() {
        recommendedCalories = savedrecommendedCalories;
      });
    }
  }

  void _calculateRecommended() async {
    String? ageData = await _authService.getUserAge();
    double age = double.tryParse(ageData ?? '') ?? 0;

    setState(() {
      if (age >= 1 && age <= 3) {
        toplevel = 150;
        bottomlevel = 90;
      } else if (age > 3 && age <= 5) {
        toplevel = 140;
        bottomlevel = 80;
      } else if (age > 5 && age <= 10) {
        toplevel = 130;
        bottomlevel = 80;
      } else if (age > 10 && age <= 14) {
        toplevel = 120;
        bottomlevel = 80;
      } else if (age > 14 && age <= 20) {
        toplevel = 110;
        bottomlevel = 70;
      } else if (age > 20) {
        toplevel = 100;
        bottomlevel = 60;
      } else {
        toplevel = 120;
        bottomlevel = 80;
      }
    });
  }



  Future<void> _showLast7DaysSleepData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Tracker')
            .orderBy('date', descending: true)
            .limit(7)
            .get();

        List<Map<String, dynamic>> sleepData = snapshot.docs
            .map((doc) => doc.data() as Map<String, dynamic>)
            .toList();

        String message ='';
        bool reachedTarget = true;
        for (var dayData in sleepData) {
          if (dayData['sleepAmount'] < recommendedSleep) {
            reachedTarget = false;
          }
        }

        if (!reachedTarget) {
          message += "You didn't reach your target on some days.\n\n";
        }else{
          message += "You were great this week. You reached all your sleep targets.\n\n";
        }

        if (sleepData.isNotEmpty) {
          var todaySleep = sleep;
          var yesterdaySleep = sleepData.first['sleepAmount'];
          if (todaySleep > yesterdaySleep) {
            message += "Today you slept more than yesterday.";
          } else {
            message += "Today you slept less than yesterday. Keep going!";
          }
        }

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView( 
              child: AlertDialog(
               backgroundColor: Colors.orange[700],
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 0),
                    Container(
                      height: 300,
                      child: BarChartSample2(), 
                    ),            
                    Text(message,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),

                  ],
                ),
                actions: [
                  TextButton(
                    child: const Text("OK",style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                   onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      }

    }catch (e) {
      print('Error fetching last 7 days data: $e');
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Error"),
            content: const Text("An error occurred while fetching the data."),
            actions: [
              TextButton(
                child: const Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }







  Future<void> _showLast7DaysWaterData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Tracker')
            .orderBy('date', descending: true)
            .limit(7)
            .get();

        List<Map<String, dynamic>> waterData = snapshot.docs
            .map((doc) => doc.data() as Map<String, dynamic>)
            .toList();

        String message ='';
        bool reachedTarget = true;
        for (var dayData in waterData) {
          if (dayData['waterAmount'] < recommendedWater) {
            reachedTarget = false;
          }
        }

        if (!reachedTarget) {
          message += "You didn't reach your target on some days.\n\n";
        }else{
          message += "You were great this week. You reached all your water targets.\n\n";
        }

        if (waterData.isNotEmpty) {
          var todayWater = water;
          var yesterdayWater = waterData.first['waterAmount'];
          if (todayWater > yesterdayWater) {
            message += "Today you drank more water than yesterday.";
          } else {
            message += "Today you drank less water than yesterday. Keep going!";
          }
        }

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView( 
              child: AlertDialog(
               backgroundColor: Colors.orange[700],
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 0),
                    Container(
                      height: 300,
                      child: BarChartSample1(), 
                    ),            
                    Text(message,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),

                  ],
                ),
                actions: [
                  TextButton(
                    child: const Text("OK"),
                   onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      }

    }catch (e) {
      print('Error fetching last 7 days water data: $e');
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Error"),
            content: const Text("An error occurred while fetching the data."),
            actions: [
              TextButton(
                child: const Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }


  Future<void> _showLast7DaysStepsData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Tracker')
            .orderBy('date', descending: true)
            .limit(7)
            .get();

        List<Map<String, dynamic>> stepsData = snapshot.docs
            .map((doc) => doc.data() as Map<String, dynamic>)
            .toList();

        String message ='';
        bool reachedTarget = true;
        for (var dayData in stepsData) {
          if (dayData['stepsAmount'] < recommendedSteps) {
            reachedTarget = false;
          }
        }

        if (!reachedTarget) {
          message += "Unfortunately, You didn't reach your target on some days.\n\n";
        }else{
          message += "Yes, You were great this week. You reached all your activity targets.\n\n";
        }

        if (stepsData.isNotEmpty) {
          var todaySteps = steps;
          var yesterdaySteps = stepsData.first['stepsAmount'];
          if (todaySteps > yesterdaySteps) {
            message += "Today you walked more than yesterday.";
          } else {
            message += "Today you walked less than yesterday. Keep going!";
          }
        }

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView( 
              child: AlertDialog(
               backgroundColor: Colors.orange[700],
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 0),
                    Container(
                      height: 300,
                      child: BarChartSample3(), 
                    ),            
                    Text(message,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),

                  ],
                ),
                actions: [
                  TextButton(
                    child: const Text("OK",style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                   onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      }

    }catch (e) {
      print('Error fetching last 7 days data: $e');
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Error"),
            content: const Text("An error occurred while fetching the data."),
            actions: [
              TextButton(
                child: const Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }



  Future<void> _showLast7DaysCaloriesData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Tracker')
            .orderBy('date', descending: true)
            .limit(7)
            .get();

        List<Map<String, dynamic>> caloriesData = snapshot.docs
            .map((doc) => doc.data() as Map<String, dynamic>)
            .toList();

        String message ='';
        bool reachedTarget = true;
        for (var dayData in caloriesData) {
          if (dayData['caloriesAmount'] < recommendedCalories) {
            reachedTarget = false;
          }
        }

        if (!reachedTarget) {
          message += "You couldn't follow the program.\n\n";
        }else{
          message += "Yes, You were great this week. You reached all your calorie targets.\n\n";
        }

        if (caloriesData.isNotEmpty) {
          var todayCalories = calories;
          var yesterdayCalories = caloriesData.first['caloriesAmount'];
          if (todayCalories > yesterdayCalories) {
            message += "Today you consumed more food than yesterday.";
          } else {
            message += "Today you consumed less food than yesterday. Keep going!";
          }
        }

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView( 
              child: AlertDialog(
               backgroundColor: Colors.orange[700],
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 0),
                    Container(
                      height: 300,
                      child: BarChartSample4(), 
                    ),            
                    Text(message,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),

                  ],
                ),
                actions: [
                  TextButton(
                    child: const Text("OK",style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                   onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      }

    }catch (e) {
      print('Error fetching last 7 days data: $e');
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Error"),
            content: const Text("An error occurred while fetching the data."),
            actions: [
              TextButton(
                child: const Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }

 void _heartGraph(){
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView( 
              child: AlertDialog(
               backgroundColor: Colors.orange[700],
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 0),
                    Container(
                     
                      height: 300,
                      child: LineChartSample1(), 
                    ),            
                    //Text(message,style: TextStyle(color: Colors.white,  fontSize: 20, fontWeight: FontWeight.bold),),

                  ],
                ),
                actions: [
                  TextButton(
                    child: const Text("OK",style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                   onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );  
 }
  
  void _checkDailyIntake() {
    String message=" ";
    String message2=" ";
    String message3=" ";
    String message4=" ";
    String message5=" ";

    if (water >= recommendedWater && sleep >= recommendedSleep && calories >= recommendedCalories && steps >= recommendedSteps ) {
      message = "YOU're GREAT.\n\n YOU REACHED ALL YOUR GOALS. \n\n";
      if(water > recommendedWater){
        message2 = "*But you drank more water than expected!        \n\n";
      }
      if(sleep > recommendedSleep){
        message3 = "*You slept more than your target!             \n\n";
      }
      if(calories > recommendedCalories){
        message4 = "*You ate a little more!                         \n\n";
      }
      if(steps > recommendedSteps){
        message5 = "*You walked more than your target!              \n\n";
      }
    } else if(water >= recommendedWater && sleep >= recommendedSleep && calories >= recommendedCalories ){
      message = "ALMOST DONE. You should walk more!!\n\n";
    }else if(water >= recommendedWater && sleep >= recommendedSleep && steps >= recommendedSteps) {
      message = "ALMOST DONE. You should eat more food throughout the day!!\n\n";
    }else if(water >= recommendedWater && calories >= recommendedCalories && steps >= recommendedSteps) {
      message = "ALMOST DONE. Maybe you should some rest!!\n\n";
    }else if(sleep >= recommendedSleep && calories >= recommendedCalories && steps >= recommendedSteps) {
      message = "ALMOST DONE. Don't forget the drink some water!!\n\n";
    }else if(water >= recommendedWater && sleep >= recommendedSleep) {
      message = "You came close. Walk more and eat something.\n\n";
    }else if(water >= recommendedWater && calories >= recommendedCalories) {
      message = "You came close. Walk more and take some rest.\n\n";
    }else if(water >= recommendedWater &&  steps >= recommendedSteps) {
      message = "You came close. Try to eat something and take some rest.\n\n";
    }else if(sleep >= recommendedSleep &&  steps >= recommendedSteps) {
      message = "You came close. Drink water and eat healthy food.\n\n";
    }else if(sleep >= recommendedSleep &&  calories >= recommendedCalories) {
      message = "You came close. Drink water and move!.\n\n";
    }else if(steps >= recommendedSteps &&  calories >= recommendedCalories) {
      message = "You came close. Drink water and take some rest!.\n\n";
    }else if(water >= recommendedWater){
      message = "Water completed. Keep going on for the other goals!.\n\n";
    }else if(sleep >= recommendedSleep){
      message = "Sleep completed. Keep going on for the other goals!.\n\n";
    }else if(calories >= recommendedCalories){
      message = "Calories completed. Keep going on for the other goals!.\n\n";
    }else if(steps >= recommendedSteps){
      message = "Activity completed. Keep going on for the other goals!.\n\n";
    }else{
      message = "You are still at the beginning of your journey. But don't worry, you will complete your goals within the day.!.\n\n";
    }
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView( 
              child: AlertDialog(
               backgroundColor: Colors.orange[700],
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 0),
                    Container(
                      height: 50,
                    ),            
                    Text(message,style: TextStyle(color: Colors.white,  fontSize: 20, fontWeight: FontWeight.bold),),
                    Text(message2,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                    Text(message3,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                    Text(message4,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                    Text(message5,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),

                  ],
                ),
                actions: [
                  TextButton(
                    child: const Text("OK",style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                   onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
  }  

  void _needtodo() {
    String message=" ";
    String message2=" ";
    String message3=" ";
    String message4=" ";
    String message5=" ";

    if (water >= recommendedWater && sleep >= recommendedSleep && calories >= recommendedCalories && steps >= recommendedSteps ) {
      message = "YOU've already reach all your goals.\n\n KEEP HEALTHY. \n\n";

    } 
    if(water < recommendedWater ){
      message2 = "*You havent drank enough water, drink a cup of water !!\n\n";
    }
    if(sleep < recommendedSleep ) {
      message3 = "*You didn't sleep enough, try to take some rest!!\n\n";
    }
    if(calories < recommendedCalories) {
      message4 = "*You didn't eat enough food, try to cook something healthy!!\n\n";
    }
    if(steps < recommendedSteps) {
      message5 = "*You didn't walked enough, go outside and walk freely!!\n\n";
    }
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView( 
              child: AlertDialog(
               backgroundColor: Colors.orange[700],
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 0),
                    Container(
                      height: 50,
                    ),            
                    Text(message,style: TextStyle(color: Colors.white,  fontSize: 20, fontWeight: FontWeight.bold),),
                    Text(message2,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                    Text(message3,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                    Text(message4,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                    Text(message5,style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),

                  ],
                ),
                actions: [
                  TextButton(
                    child: const Text("OK",style: TextStyle(color: Colors.white,  fontSize: 16, fontWeight: FontWeight.bold),),
                   onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
  }  



  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: ListView(
        children: [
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
                    'HEALTYOU',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w900,
                      color: Colors.orange[800],
                      letterSpacing: 6,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline,
                            size: 50, color: Colors.orange[800]),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.count(
                      crossAxisCount: 1,
                      childAspectRatio: 7,
                      mainAxisSpacing: 8.0,
                      crossAxisSpacing: 8.0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        ElevatedButton(
                           onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Hello ${userName ?? ''}, ask me!',
                                style: const TextStyle(
                                    fontSize: 14, color: Color.fromARGB(255, 235, 106, 0), fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),                        
                        ElevatedButton(
                          onPressed: _checkDailyIntake,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.orange[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'How is my day going?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: _needtodo,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.orange[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'What should I do for the rest of the day?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white),
                              ),
                            ],
                          ),
                        ),   
                        ElevatedButton(
                          onPressed: _showLast7DaysSleepData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.orange[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'How about my sleep durations?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white),
                              ),
                            ],
                          ),
                        ),                                             
                        ElevatedButton(
                          onPressed: _showLast7DaysWaterData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.orange[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'What is my water drinking schedule?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: _heartGraph,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.orange[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Show me the Heart Rhythm graph',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white),
                              ),
                            ],
                          ),
                        ), 
                        ElevatedButton(
                          onPressed: _showLast7DaysStepsData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.orange[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Was I active this week?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white),
                              ),
                            ],
                          ),
                        ),    
                        ElevatedButton(
                          onPressed: _showLast7DaysCaloriesData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.orange[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Consumed Calories?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white),
                              ),
                            ],
                          ),
                        ),                      
                      ],
                    ),
                  ),
                  const SizedBox(height: 1000)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


}

/*
import 'package:flutter/material.dart';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:homepage/services/auth_service.dart';

class MentalHealthPage extends StatefulWidget {
  const MentalHealthPage({super.key});

  @override
  _MentalHealthPageState createState() => _MentalHealthPageState();
}

class _MentalHealthPageState extends State<MentalHealthPage> {
  final AuthService _authService = AuthService();
  int water = 0;
  int sleep = 0;
  int steps = 0;
  int calories = 0;
  int caloriesLost = 0;
  int caloriesTake = 0;
  double recommendedWater = 0;
  double recommendedSleep = 0;
  double recommendedSteps = 1000;
  double recommendedCalories = 0;
  int top = 0;
  int bottom = 0;
  int toplevel = 0;
  int bottomlevel = 0;
  String? userName;
  String statusMessage = '';
  String date = ' ';

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadDate();
    _loadSleepAmount();
    _loadWaterAmount();
    _loadStepsAmount();
    _loadCaloriesAmount();
    _loadTopAmount();
    _loadBottomAmount();
    _loadCaloriesTakeAmount();
    _loadCaloriesLostAmount();
    _loadRecommendedWater();
    _loadRecommendedSleep();
    _loadRecommendedCalories();
    _calculateRecommended();
  }

  Future<void> _loadUserData() async {
    String? name = await _authService.getUserName();
    if (name != null) {
      setState(() {
        userName = name;
      });
    }
  }

  void _loadSleepAmount() async {
    int? savedSleep = await _authService.getUserSleepAmount();
    if (savedSleep != null) {
      setState(() {
        sleep = savedSleep;
      });
    }
  }

  void _loadWaterAmount() async {
    int? savedWater = await _authService.getUserWaterAmount();
    if (savedWater != null) {
      setState(() {
        water = savedWater;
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

  void _loadCaloriesAmount() async {
    int? savedCalories = await _authService.getUserCaloriesAmount();
    if (savedCalories != null) {
      setState(() {
        calories = savedCalories;
      });
    }
  }

  void _loadTopAmount() async {
    int? savedTop = await _authService.getUserHeartUpper();
    if (savedTop != null) {
      setState(() {
        top = savedTop;
      });
    }
  }

  void _loadBottomAmount() async {
    int? savedBottom = await _authService.getUserHeartLower();
    if (savedBottom != null) {
      setState(() {
        bottom = savedBottom;
      });
    }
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

  void _loadDate() async {
    String? lastDate = await _authService.getLastResetDate();
    if (lastDate != null) {
      setState(() {
        date = lastDate;
      });
    }
  }

  void _loadRecommendedWater() async {
    double? savedrecommendedWater = await _authService.getUserRecommendedWater();
    if (savedrecommendedWater != null) {
      setState(() {
        recommendedWater = savedrecommendedWater;
      });
    }
  }

  void _loadRecommendedSleep() async {
    double? savedrecommendedSleep = await _authService.getUserRecommendedSleep();
    if (savedrecommendedSleep != null) {
      setState(() {
        recommendedSleep = savedrecommendedSleep;
      });
    }
  }

  void _loadRecommendedCalories() async {
    double? savedrecommendedCalories = await _authService.getUserRecommendedCalories();
    if (savedrecommendedCalories != null) {
      setState(() {
        recommendedCalories = savedrecommendedCalories;
      });
    }
  }

  void _calculateRecommended() async {
    String? ageData = await _authService.getUserAge();
    double age = double.tryParse(ageData ?? '') ?? 0;

    setState(() {
      if (age >= 1 && age <= 3) {
        toplevel = 150;
        bottomlevel = 90;
      } else if (age > 3 && age <= 5) {
        toplevel = 140;
        bottomlevel = 80;
      } else if (age > 5 && age <= 10) {
        toplevel = 130;
        bottomlevel = 80;
      } else if (age > 10 && age <= 14) {
        toplevel = 120;
        bottomlevel = 80;
      } else if (age > 14 && age <= 20) {
        toplevel = 110;
        bottomlevel = 70;
      } else if (age > 20) {
        toplevel = 100;
        bottomlevel = 60;
      } else {
        toplevel = 120;
        bottomlevel = 80;
      }
    });
  }

  void _checkWaterIntake() {
    String message;
    if (water >= recommendedWater) {
      message = "Your water intake today was good.";
    } else {
      message = "--You should drink more water throughout the day.";
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("About your daily activies"),
          content: Text(message),
          actions: [
            TextButton(
              child: Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: ListView(
        children: [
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
                    'What do you want to ask?',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w900,
                      color: Colors.orange[800],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline,
                            size: 50, color: Colors.orange[800]),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.count(
                      crossAxisCount: 1,
                      childAspectRatio: 7,
                      mainAxisSpacing: 8.0,
                      crossAxisSpacing: 8.0,
                      shrinkWrap: true,
                      physics:
                          NeverScrollableScrollPhysics(), // ListView'e bağlı olduğunda yukarı doğru kaydırma engelle
                      children: [
                        ElevatedButton(
                          onPressed: _checkWaterIntake,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Color.fromARGB(230, 245, 225, 200), //Color.fromARGB(255, 230, 229, 229),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'How is my day going?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.amber[900]),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Color.fromARGB(230, 245, 225, 200), //Color.fromARGB(255, 230, 229, 229),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'What should I do for the rest of the day?',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.amber[900]),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 1000)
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
