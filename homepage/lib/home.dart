
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:homepage/aims.dart';
import 'package:homepage/counter/activity.dart';
import 'package:homepage/counter/calorieview.dart';
import 'package:homepage/counter/mentality.dart';
import 'package:homepage/counter/heart.dart';
import 'package:homepage/counter/sleep.dart';
import 'package:homepage/counter/water.dart';
import 'package:homepage/information_user.dart';
import 'package:homepage/screens/welcome_screen.dart';
import 'package:homepage/services/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthService _authService = AuthService();
  int water = 0;
  int sleep = 0;
  int steps=0;
  int calories=0;
  int top=0;
  int bottom=0;
  int caloriesLost = 0;
  int caloriesTake = 0;
  double recommendedWater=0;
  double recommendedSleep=0;
  double recommendedSteps=0;
  double recommendedCalories=0;
  String?userName;
  String statusMessage = '';
  String date =' ';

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
    _checkAndReset();

  }  

  Future<void> _loadUserData() async {
    String? name = await _authService.getUserName();
    if (name != null) {
      setState(() {
        userName = name;
      });
    }
    _checkAndSetStatusMessage();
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

 

  Future<void> _checkAndReset() async {
    String? lastResetDate = await _authService.getLastResetDate();
    DateTime now = DateTime.now();
    DateTime lastResetDateTime = lastResetDate != null ? DateTime.parse(lastResetDate) : now.subtract(Duration(days: 1));

    if (now.day != lastResetDateTime.day) {
      _authService.updateTracker(lastResetDateTime, water, sleep, steps, calories,top, bottom, caloriesLost, caloriesTake );
      _reset();
      _authService.updateLastResetDate(now);
      _authService.updateTracker(now, water, sleep, steps, calories,top, bottom, caloriesLost, caloriesTake );
    }
  }

  Future<void> _reset() async {
    setState(() {
      water = 0;
      sleep=0;
      steps=0;
      calories=0;
      top=0;
      bottom=0;
      caloriesLost=0;
      caloriesTake=0;
    });
    _authService.updateUserWaterAmount(0);
    _authService.updateUserSleepAmount(0);
    _authService.updateUserStepsAmount(0);
    _authService.updateUserCaloriesAmount(0);
    _authService.updateUserHeartUpper(0);
    _authService.updateUserHeartLower(0);
    _authService.updateUserLostCaloriesAmount(0);
    _authService.updateUserTakeCaloriesAmount(0);
  }

  Future<void> _checkAndSetStatusMessage() async {
    String? lastResetDate = await _authService.getLastResetDate();
    DateTime now = DateTime.now();
    DateTime lastResetDateTime = lastResetDate != null ? DateTime.parse(lastResetDate) : now.subtract(const Duration(days: 1));

    setState(() {
      statusMessage = now.day != lastResetDateTime.day
          ? "You can start recording today's activities"
          : "You are doing great! Keep it up!";
    });
    _loadDate();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
          title: Text(
            'HEALTHYOU',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 4,),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.account_circle, color: Colors.white),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      backgroundColor: Colors.orange[700],
                      title: Text("Log out",style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, fontSize: 16),),
                      content: Text("Are you sure you want to log out?",style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    WelcomeScreen(),
                              ),
                            );
                          },
                          child: Text("Log out",style: TextStyle(color: Colors.white,  fontSize: 16),),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text("Cancel",style: TextStyle(color: Colors.white,  fontSize: 16),),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.amber[900],
                ),
                child: Text(
                  'View and Set',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                title: Text('Set Profile', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.amber[900])),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyProfilePage()),
                  );
                },
              ),
              ListTile(
                title: Text('Set Targets', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.amber[900])),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>AimsPage()),
                  );
                },
              ),
            ],
          ),
        ),
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/wlp.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              bottom: 0.0,
              left: 0,
              right: 0,
              child: MyHomePage(),
            ),
            Positioned(
              top: 90.0,
              left: 20.0,
              child: Text(
                'Hello! ${userName ?? ''}',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top: 113.0,
              left: 20.0,
              child: Text(
                ' $date',
                style: TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),            
            Positioned(
              top: 140.0,
              left: 20.0,
              child: Text(
                statusMessage,
                style: TextStyle(color: Colors.white70, fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),            
          ],
        ),
      ),
    );
  }
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('userName', userName));
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end, // Butonları en alta hizala
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 1.0,
            mainAxisSpacing: 8.0,
            crossAxisSpacing: 8.0,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(), // ListView'e bağlı olduğunda yukarı doğru kaydırma engelle
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SleepPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.bed, size: 50, color: Colors.amber[900]),
                    SizedBox(height: 10),
                    Text(
                      'Sleep',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber[900]),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WaterPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.local_drink, size: 50, color: Colors.amber[900]),
                    SizedBox(height: 10),
                    Text(
                      'Water',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber[900]),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HeartPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //Icon(Icons.accessibility_new, size: 50, color: Colors.amber[900]),
                    Icon(Icons.monitor_heart, size: 50, color: Colors.amber[900]),
                    SizedBox(height: 10),
                    Text(
                      'Heart',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber[900]),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ActivityPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.directions_walk, size: 50, color: Colors.amber[900]),
                    SizedBox(height: 10),
                    Text(
                      'Activity',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber[900]),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ViewPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.local_dining, size: 50, color: Colors.amber[900]),
                    SizedBox(height: 10),
                    Text(
                      'Calorie',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber[900]),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MentalHealthPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.chat_bubble, size: 50, color: Colors.amber[900]),
                    SizedBox(height: 10),
                    Text(
                      'Support ',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber[900]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}