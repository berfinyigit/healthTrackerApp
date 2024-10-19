import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';

class DisplayWeightPage extends StatelessWidget {
  final AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(''),
      ),
      body: Center(
        child: FutureBuilder<String?>(
          future: authService.getUserWeight(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Hata: ${snapshot.error}');
            } else if (snapshot.hasData) {
              return Text(': ${snapshot.data}');
            } else {
              return Text('');
            }
          },
        ),
      ),
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart'; // AuthService sınıfının bulunduğu dosyanın yolu

class WaterPage extends StatefulWidget {
  const WaterPage({Key? key}) : super(key: key);
  

  @override
  _WaterPageState createState() => _WaterPageState();
}

class _WaterPageState extends State<WaterPage> {
  int water = 0;
  double recommendedIntake=0;

  // AuthService sınıfını oluşturalım
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
  }

  void increaseHours() {
    setState(() {
      water = water + 200;
    });
  }

  void decreaseHours() {
    setState(() {
      if (water > 0) {
        water = water - 200;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Water'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: FutureBuilder<String?>(
                future: _authService.getUserWeight(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text('error: ${snapshot.error}');
                  } else if (snapshot.hasData) {
                    double weight = double.tryParse(snapshot.data!) ?? 0;
                    recommendedIntake = weight * 0.033*1000;
                    return Container(
                      margin: EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: Colors.indigo[200],
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 20.0),
                              child: Text(
                                'The recommended daily water intake for an individual is ${recommendedIntake.toStringAsFixed(0)} ml.',
                                style: TextStyle(
                                  fontSize: 15.0,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Text(
                            '$water ml',
                            style: const TextStyle(
                              fontSize: 30.0,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Text('No Data.');
                  }
                },
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.indigo[200],
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 1.0,
                          height: 0.0,
                          color: Colors.transparent,
                        ),
                        Container(
                          width: 1.0,
                          height: 40.0,
                          color: Colors.transparent,
                        ),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            increaseHours();
                          },
                          color: Colors.white,
                        ),
                        Container(
                          width: 4.0,
                          height: 40.0,
                          color: Colors.white,
                        ),
                        IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: () {
                            decreaseHours();
                          },
                          color: Colors.white,
                        ),
                        Container(
                          width: 1.0,
                          height: 40.0,
                          color: Colors.transparent,
                        ),
                        Container(
                          width: 1.0,
                          height: 40.0,
                          color: Colors.transparent,
                        ),
                      ],
                    ),
                    if (water >= recommendedIntake) 
                      Text(
                        'You have drunk enough water today!',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.white,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}*/









/*import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart'; // AuthService sınıfının bulunduğu dosyanın yolu

class WaterPage extends StatefulWidget {
  const WaterPage({Key? key}) : super(key: key);
  

  @override
  _WaterPageState createState() => _WaterPageState();
}

class _WaterPageState extends State<WaterPage> {
  int water = 0;
  double recommendedIntake = 0;

  // AuthService sınıfını oluşturalım
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _calculateRecommendedIntake();
  }

  void increaseHours() {
    setState(() {
      water += 200;
    });
  }

  void decreaseHours() {
    setState(() {
      if (water > 0) {
        water -= 200;
      }
    });
  }

  void _calculateRecommendedIntake() async {
    String? weightData = await _authService.getUserWeight();
    double weight = double.tryParse(weightData ?? '') ?? 0;
    setState(() {
      recommendedIntake = weight * 0.033 * 1000;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Water'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: Colors.indigo[200],
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          'The recommended daily water intake for an individual is ${recommendedIntake.toStringAsFixed(0)} ml.',
                          style: TextStyle(
                            fontSize: 15.0,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        '$water ml',
                        style: const TextStyle(
                          fontSize: 30.0,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (water >= recommendedIntake) 
              Container(
                margin: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.indigo[200],
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10.0),
                    Text(
                      'You have drunk enough water today!',
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.indigo[200],
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: increaseHours,
                      color: Colors.white,
                    ),
                    IconButton(
                      icon: Icon(Icons.remove),
                      onPressed: decreaseHours,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/











/*
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart'; // AuthService sınıfının bulunduğu dosyanın yolu

class WaterPage extends StatefulWidget {
  const WaterPage({Key? key}) : super(key: key);
  

  @override
  _WaterPageState createState() => _WaterPageState();
}

class _WaterPageState extends State<WaterPage> {
  int water = 0;
  double recommendedIntake = 0;
  bool showCongratulations = false;

  // AuthService sınıfını oluşturalım
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _calculateRecommendedIntake();
  }

  void increaseHours() {
    setState(() {
      water += 200;
      checkShowCongratulations();
    });
  }

  void decreaseHours() {
    setState(() {
      if (water > 0) {
        water -= 200;
        checkShowCongratulations();
      }
    });
  }

  void _calculateRecommendedIntake() async {
    String? weightData = await _authService.getUserWeight();
    double weight = double.tryParse(weightData ?? '') ?? 0;
    setState(() {
      recommendedIntake = weight * 0.033 * 1000;
    });
  }

  void checkShowCongratulations() {
    if (water >= recommendedIntake && !showCongratulations) {
      setState(() {
        showCongratulations = true;
      });
    } else if (water < recommendedIntake && showCongratulations) {
      setState(() {
        showCongratulations = false;
      });
    }
  }  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Water'),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              margin: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.indigo[200],
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        'The recommended daily water intake for an individual is ${recommendedIntake.toStringAsFixed(0)} ml.',
                        style: const TextStyle(
                          fontSize: 15.0,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      '$water ml',
                      style: const TextStyle(
                        fontSize: 30.0,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              margin: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.indigo[200],
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 1.0,
                        height: 0.0,
                        color: Colors.transparent,
                      ),
                      Container(
                        width: 1.0,
                        height: 40.0,
                        color: Colors.transparent,
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          increaseHours();
                        },
                        color: Colors.white,
                      ),
                      Container(
                        width: 4.0,
                        height: 40.0,
                        color: Colors.white,
                      ),
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          decreaseHours();
                        },
                        color: Colors.white,
                      ),
                      Container(
                        width: 1.0,
                        height: 40.0,
                        color: Colors.transparent,
                      ),
                      Container(
                        width: 1.0,
                        height: 40.0,
                        color: Colors.transparent,
                      ),
                    ],
                  ),
                  if (showCongratulations) 
                    Text(
                      'You have drunk enough water today!',
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.white,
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
} */
