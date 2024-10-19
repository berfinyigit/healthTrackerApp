import 'package:flutter/material.dart';
import 'package:homepage/home.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:homepage/widgets/custom_scaffold.dart';

class AimsPage extends StatefulWidget {
  @override
  _AimsPageState createState() => _AimsPageState();
}

class _AimsPageState extends State<AimsPage> {
  final _formSignupKey = GlobalKey<FormState>();
  final TextEditingController _recommendedWaterController = TextEditingController();
  final TextEditingController _recommendedSleepController = TextEditingController();
  final TextEditingController _recommendedStepsController = TextEditingController();
  final TextEditingController _recommendedCaloriesController = TextEditingController();

  AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadCurrentUserData();
  }

  void _loadCurrentUserData() async {
    final double? water = await _authService.getUserRecommendedWater();
    final double? sleep = await _authService.getUserRecommendedSleep();
    final double? steps = await _authService.getUserRecommendedSteps();
    final double? calories = await _authService.getUserRecommendedCalories();

    if (water != null) _recommendedWaterController.text = water.toString();
    if (sleep != null) _recommendedSleepController.text = sleep.toString();
    if (steps != null) _recommendedStepsController.text = steps.toString();
    if (calories != null) _recommendedCaloriesController.text = calories.toString();
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.orange[700],
          content: Text(
            'New targets launched',
            style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          contentPadding: EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 0),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  },
                  child: Text(
                    'Nice!',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    ).then((value) {
      if (value != null && value) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        children: [
          const Expanded(
            flex: 1,
            child: SizedBox(
              height: 10,
            ),
          ),
          Expanded(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 50.0, 25.0, 20.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formSignupKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Update Targets',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: Colors.orange[800],
                        ),
                      ),
                      const SizedBox(
                        height: 40.0,
                      ),
                      TextFormField(
                        controller: _recommendedSleepController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a target';
                          } else {
                            double recommendedSleep = double.tryParse(value)!;
                            if (recommendedSleep < 1 || recommendedSleep > 15) {
                              return 'Please enter a valid target between 1 and 15';
                            }
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Sleep duration'),
                          hintText: 'Enter your Sleep target',
                          hintStyle: const TextStyle(
                            color: Colors.black26,
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.orange,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: _recommendedWaterController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Water target';
                          } else {
                            double recommendedWater = double.tryParse(value)!;
                            if (recommendedWater < 1 || recommendedWater > 6000) {
                              return 'Please enter a valid target between 1 and 6000';
                            }
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Water'),
                          hintText: 'Enter your water target',
                          hintStyle: const TextStyle(
                            color: Colors.black26,
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.orange,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: _recommendedStepsController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your activity target';
                          } else {
                            double recommendedSteps = double.tryParse(value)!;
                            if (recommendedSteps < 1 || recommendedSteps > 20000) {
                              return 'Please enter a valid target between 1 and 20000';
                            }
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Steps'),
                          hintText: 'Enter your Activity target',
                          hintStyle: const TextStyle(
                            color: Colors.black26,
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.orange,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: _recommendedCaloriesController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your calorie target';
                          } else {
                            double recommendedCalories = double.tryParse(value)!;
                            if (recommendedCalories < 500 || recommendedCalories > 5000) {
                              return 'Please enter a valid target between 500 and 5000';
                            }
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Calories'),
                          hintText: 'Enter your Activity target',
                          hintStyle: const TextStyle(
                            color: Colors.black26,
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black12,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.orange,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (_formSignupKey.currentState!.validate()) {
                              try {
                                await _authService.updateUserRecommendedSleep(double.parse(_recommendedSleepController.text));
                                await _authService.updateUserRecommendedWater(double.parse(_recommendedWaterController.text));
                                await _authService.updateUserRecommendedSteps(double.parse(_recommendedStepsController.text));
                                await _authService.updateUserRecommendedCalories(double.parse(_recommendedCaloriesController.text));

                                _showSuccessDialog(context);
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Problem exists.'),
                                  ),
                                );
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(
                             backgroundColor: Colors.orange[700],
                             shape: RoundedRectangleBorder(
                             borderRadius: BorderRadius.circular(20.0),
                           ),
                          ),                          
                          child: const Text('Save',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontWeight: FontWeight.bold, fontSize: 16),),
                        ),
                      ),
                      const SizedBox(
                        height: 30.0,
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
