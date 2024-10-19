
import 'package:flutter/material.dart';
import 'package:homepage/aims.dart';
import 'package:homepage/home.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:homepage/widgets/custom_scaffold.dart';


class MyProfilePage extends StatefulWidget {
  @override
  _MyProfilePageState createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  final _formSignupKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  bool agreePersonalData = true;
  bool _passwordVisible = false;

  AuthService _authService = AuthService();
  double recommendedWater=0;
  double recommendedSleep=0;
  double recommendedSteps=0;
  double recommendedCalories=0;  


  @override
  void initState() {
    super.initState();
    _calculateRecommended();

  }   

 void _calculateRecommended() async {
  String? weightData = await _authService.getUserWeight();
  double weight = double.tryParse(weightData ?? '') ?? 0;
  String? ageData = await _authService.getUserAge();
  double age = double.tryParse(ageData ?? '') ?? 0;
  String? heightData = await _authService.getUserHeight();
  double height = double.tryParse(heightData ?? '') ?? 0;    

  setState(() {
    if (age >= 1 && age <= 5) {
      recommendedSleep = 13;
    } else if (age > 5 && age <= 13) {
      recommendedSleep = 10;
    } else if (age > 13 && age <= 17) {
      recommendedSleep = 9;
    } else if (age > 17 && age <= 25) {
      recommendedSleep = 8;
    } else if (age > 25 && age <= 65) {
      recommendedSleep = 7;
    } else if (age > 65) {
      recommendedSleep = 8;
    }

    recommendedWater = weight * 0.033 * 1000;
    recommendedCalories = 655 + 9.6 * weight + 1.8 * height - 4.7 * age;
    recommendedSteps=10000;
  }); 

  _authService.updateUserRecommendedWater(recommendedWater);   
  _authService.updateUserRecommendedSleep(recommendedSleep);
  _authService.updateUserRecommendedCalories(recommendedCalories);
  _authService.updateUserRecommendedSteps(recommendedSteps);
 } 

 void _showSuccessDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
title: Text("Saved",style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, fontSize: 16),),        
        backgroundColor: Colors.orange[700],
        content: Text(
          'New targets launched',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        contentPadding: EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 0),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>AimsPage()),
                  );
                },
                child: Text(
                  'Edit targets',
                  style: TextStyle(color: Colors.white,  fontSize: 16),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                child: Text(
                  'Cancel',
                  style: TextStyle(color: Colors.white,  fontSize: 16),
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
                        'Update profile',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: Colors.orange[800],
                        ),
                      ),
                      const SizedBox(
                        height: 40.0,
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      const SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Age';
                          } else {
                            int age = int.tryParse(value)!;
                            if (age < 1 || age > 100) {
                              return 'Please enter a valid age between 1 and 100';
                            }
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Age'),
                          hintText: 'Enter your age',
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
                        controller: _weightController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Weight as kg';
                          } else {
                            int weight = int.tryParse(value)!;
                            if (weight < 1 || weight > 300) {
                              return 'Please enter a valid weight between 1 and 300';
                            }
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Weight'),
                          hintText: 'Enter your weight',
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
                        controller: _heightController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Height as cm';
                          } else {
                            int height = int.tryParse(value)!;
                            if (height < 1 || height > 300) {
                              return 'Please enter a valid height between 1 and 300';
                            }
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('Height'),
                          hintText: 'Enter your height',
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
                        controller: _passwordController,
                        obscureText: !_passwordVisible,
                        obscuringCharacter: '*',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Password for saving datas';
                          } 
                          return null;
                        },
                        decoration: InputDecoration(
                          label: const Text('New Password'),
                          hintText: 'Enter your new Password',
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
                          suffixIcon: IconButton(
                            icon: Icon(
                              _passwordVisible ? Icons.visibility : Icons.visibility_off,
                              color: Colors.black26,
                            ),
                            onPressed: () {
                              setState(() {
                                _passwordVisible = !_passwordVisible;
                              });
                            },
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
                          onPressed: () {
                            if (_formSignupKey.currentState!.validate()) {
                                _authService
                                    .updatePerson(
                                      _passwordController.text,
                                      _ageController.text,
                                      _weightController.text,
                                      _heightController.text,
                                    )
                                    .then((value) {
                                  if (value != null) {
                                    _calculateRecommended();
                                    _showSuccessDialog(context);  
                                     
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('problem exists.'),
                                      ),
                                    );
                                  }
                                });
                              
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