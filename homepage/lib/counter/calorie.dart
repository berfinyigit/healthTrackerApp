/*
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:homepage/widgets/custom_scaffold.dart';

class CaloriePage extends StatefulWidget {
  @override
  _CaloriePageState createState() => _CaloriePageState();
}

class _CaloriePageState extends State<CaloriePage> {
  int caloriesTake = 0;
  int calories = 0;
  final AuthService _authService = AuthService();
  TextEditingController _searchController = TextEditingController();
  List<dynamic> _foods = [];
  //List<String> _consumedCalories = [];

  void _searchFood(String query) async {
    final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
    final String url = 'https://api.collectapi.com/food/calories?query=$query';
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'authorization': 'apikey $apiKey',
        'content-type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['success']) {
        setState(() {
          _foods = data['result']?.map((food) {
            return {
              'name': food['name'],
              'kcal': food['kcal'],
              'weight': food['weight'],
            };
          }).toList() ?? [];
        });
      } else {
        throw Exception('API request failed: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load foods: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTakeCaloriesAmount();
    _loadCaloriesAmount();
  }  

  void _loadTakeCaloriesAmount() async {
    int? savedTakeCalories = await _authService.getUserTakeCaloriesAmount();
    if (savedTakeCalories != null) {
      setState(() {
        caloriesTake = savedTakeCalories;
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



  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.amber[700],
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for a Food',
                          hintStyle: TextStyle(color: Colors.white70),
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
                  _searchFood(_searchController.text);
                },
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _foods.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(1),
                      borderRadius: BorderRadius.circular(10.0),
                      /*boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(1),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],*/
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _foods[index]['name'],
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${_foods[index]['weight']}',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${_foods[index]['kcal']}',
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            ElevatedButton(
                              onPressed: () {
                              },
                              child: Icon(Icons.add, color: Colors.white),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[900],
                                padding: EdgeInsets.all(8),
                                shape: CircleBorder(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container( 
            padding: const EdgeInsets.all(16.0),
            color: Colors.orange[700],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Consumed Foods for Today',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),

                SizedBox(height: 8),
                Text(
                  'Total Calorie: $caloriesTake',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


*/
/*
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CaloriePage extends StatefulWidget {
  @override
  _CaloriePageState createState() => _CaloriePageState();
}

class _CaloriePageState extends State<CaloriePage> {
  int caloriesTake = 0;
  int calories = 0;
  final AuthService _authService = AuthService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _foods = [];
  List<Map<String, dynamic>> _consumedFoods = [];


  /*void _searchFood(String query) async {
    final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
    final String url = 'https://api.collectapi.com/food/calories?query=$query';
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'authorization': 'apikey $apiKey',
        'content-type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['success']) {
        setState(() {
          _foods = List<Map<String, dynamic>>.from(data['result']?.map((food) {
            return {
              'name': food['name'],
              'kcal': food['kcal'],
              'weight': food['weight'],
            };
          }) ?? []);
        });
      } else {
        throw Exception('API request failed: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load foods: ${response.statusCode}');
    }
  }*/

  void _searchFood(String query) async {
  final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
  final String url = 'https://api.collectapi.com/food/calories?query=$query';
  final response = await http.get(
    Uri.parse(url),
    headers: {
      'authorization': 'apikey $apiKey',
      'content-type': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    final Map<String, dynamic> data = json.decode(response.body);
    if (data['success']) {
      setState(() {
        _foods = List<Map<String, dynamic>>.from(data['result'].map((food) => {
          'name': food['name'],
          'kcal': food['kcal'],
          'weight': food['weight'],
        }));
      });
    } else {
      throw Exception('API request failed: ${data['message']}');
    }
  } else {
    throw Exception('Failed to load foods: ${response.statusCode}');
  }
}


  void _addFoodToConsumed(String name, int kcal, int weight) async {
  User? user = _auth.currentUser;
  final DateTime now = DateTime.now();
  final String today = "${now.year}-${now.month}-${now.day}";

  if (user != null) {
    DocumentReference docRef = _firestore
        .collection('person')
        .doc(user.uid)  // userId'i string olarak kullanın
        .collection('Tracker')
        .doc(today)
        .collection('foods')
        .doc();

    await docRef.set({
      'name': name,
      'kcal': kcal,
      'weight': weight,
    });

    setState(() {
      _consumedFoods.add({
        'id': docRef.id,
        'name': name,
        'kcal': kcal,
        'weight': weight,
      });
      caloriesTake += kcal;
    });

    await _authService.updateUserTakeCaloriesAmount(caloriesTake);
  }
}

void _removeFoodFromConsumed(String id, int kcal) async {
  User? user = _auth.currentUser;
  final DateTime now = DateTime.now();
  final String today = "${now.year}-${now.month}-${now.day}";

  if (user != null) {
    await _firestore
        .collection('person')
        .doc(user.uid)  // userId'i string olarak kullanın
        .collection(' Tracker')
        .doc(today)
        .collection('foods')
        .doc(id)
        .delete();

    setState(() {
      _consumedFoods.removeWhere((food) => food['id'] == id);
      caloriesTake -= kcal;
    });

    await _authService.updateUserTakeCaloriesAmount(caloriesTake);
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

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.amber[700],
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for a Food',
                          hintStyle: TextStyle(color: Colors.white70),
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
                  _searchFood(_searchController.text);
                },
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _foods.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _foods[index]['name'],
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${_foods[index]['weight']} g',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${_foods[index]['kcal']} kcal',
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            ElevatedButton(
                              onPressed: () {
                                _addFoodToConsumed(
                                  _foods[index]['name'],
                                  _foods[index]['kcal'],
                                  _foods[index]['weight'],
                                );
                              },
                              child: Icon(Icons.add, color: Colors.white),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[900],
                                padding: EdgeInsets.all(8),
                                shape: CircleBorder(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.orange[700],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Consumed Foods for Today',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: _consumedFoods.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(
                        _consumedFoods[index]['name'],
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '${_consumedFoods[index]['weight']} g - ${_consumedFoods[index]['kcal']} kcal',
                        style: TextStyle(color: Colors.black),
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.remove_circle, color: Colors.red),
                        onPressed: () {
                          _removeFoodFromConsumed(
                            _consumedFoods[index]['id'],
                            _consumedFoods[index]['kcal'],
                          );
                        },
                      ),
                    );
                  },
                ),
                SizedBox(height: 8),
                Text(
                  'Total Calorie: $caloriesTake',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

  /*void _addFoodToFirestore(String name, String kcal, String weight) async {
    try {
      final user = await _authService.getCurrentUser();
      if (user != null) {
        final String today = DateFormat('yyyy-MM-dd').format(DateTime.now());
        final DocumentReference trackerDocRef = _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Tracker')
            .doc(today);

        // Günlük belgeyi oluştur veya güncelle
        await trackerDocRef.set({
          'date': today,
        }, SetOptions(merge: true));

        // Foods koleksiyonuna yiyecek ekle
        await trackerDocRef.collection('Foods').doc(name).set({
          'name': name,
          'kcal': kcal,
          'weight': weight,
        });

        // Kalori miktarını güncelle
        setState(() {
          caloriesTake += int.parse(kcal);
        });

        // Kullanıcının aldığı kalori miktarını güncelle
        await _authService.updateUserTakeCaloriesAmount(caloriesTake);
        print('Food added successfully: $name');
      } else {
        print("User not found.");
      }
    } catch (e) {
      print('Error adding food to Firestore: $e');
    }
  }*/

*/


/*
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class CaloriePage extends StatefulWidget {
  @override
  _CaloriePageState createState() => _CaloriePageState();
}

class _CaloriePageState extends State<CaloriePage> {
  int caloriesTake = 0;
  int calories = 0;
  String date =' ';
  DateTime now = DateTime.now();
  final AuthService _authService = AuthService();
  TextEditingController _searchController = TextEditingController();
  List<dynamic> _foods = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  void _searchFood(String query) async {
    final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
    final String url = 'https://api.collectapi.com/food/calories?query=$query';
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'authorization': 'apikey $apiKey',
        'content-type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['success']) {
        setState(() {
          _foods = data['result']?.map((food) {
            return {
              'name': food['name'] as String,
              'kcal': food['kcal'].toString(),
              'weight': food['weight'].toString(),
            };
          }).toList() ?? [];
        });
      } else {
        throw Exception('API request failed: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load foods: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTakeCaloriesAmount();
    _loadCaloriesAmount();
  }

  void _loadTakeCaloriesAmount() async {
    int? savedTakeCalories = await _authService.getUserTakeCaloriesAmount();
    if (savedTakeCalories != null) {
      setState(() {
        caloriesTake = savedTakeCalories;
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



  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.amber[700],
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for a Food',
                          hintStyle: TextStyle(color: Colors.white70),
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
                  _searchFood(_searchController.text);
                },
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _foods.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _foods[index]['name'],
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${_foods[index]['weight']}g',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${_foods[index]['kcal']} kcal',
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            ElevatedButton(
                              onPressed: () {
                                _authService.updateFoods(
                                  now,
                                  _foods[index]['name'],
                                  _foods[index]['kcal'],
                                  _foods[index]['weight'],
                                );
                              },
                              child: Icon(Icons.add, color: Colors.white),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[900],
                                padding: EdgeInsets.all(8),
                                shape: CircleBorder(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.orange[700],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Consumed Foods for Today',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Total Calorie: $caloriesTake',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/

/*
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class CaloriePage extends StatefulWidget {
  @override
  _CaloriePageState createState() => _CaloriePageState();
}

class _CaloriePageState extends State<CaloriePage> {
  int caloriesTake = 0;
  int calories = 0;
  DateTime now = DateTime.now();
  final AuthService _authService = AuthService();
  TextEditingController _searchController = TextEditingController();
  List<dynamic> _foods = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  void _searchFood(String query) async {
    final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
    final String url = 'https://api.collectapi.com/food/calories?query=$query';
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'authorization': 'apikey $apiKey',
        'content-type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['success']) {
        setState(() {
          _foods = data['result']?.map((food) {
            return {
              'name': food['name'] as String,
              'kcal': food['kcal'].toString(),
              'weight': food['weight'].toString(),
            };
          }).toList() ?? [];
        });
      } else {
        throw Exception('API request failed: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load foods: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTakeCaloriesAmount();
    _loadCaloriesAmount();
  }

  void _loadTakeCaloriesAmount() async {
    int? savedTakeCalories = await _authService.getUserTakeCaloriesAmount();
    if (savedTakeCalories != null) {
      setState(() {
        caloriesTake = savedTakeCalories;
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

  Future<List<Map<String, dynamic>>> _fetchTodayFoods() async {
    List<Map<String, dynamic>> todayFoods = [];
    try {
      final user = await _authService.getCurrentUser();
      if (user != null) {
        final String today = DateFormat('yyyy-MM-dd').format(DateTime.now());
        final QuerySnapshot snapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Foods')
            .where('date', isEqualTo: today)
            .get();

        todayFoods = snapshot.docs.map((doc) {
          return {
            'name': doc['foodName'],
            'kcal': doc['kcal'],
            'weight': doc['weight'],
          };
        }).toList();
      }
    } catch (e) {
      print('Error fetching today foods: $e');
    }
    return todayFoods;
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.amber[700],
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for a Food',
                          hintStyle: TextStyle(color: Colors.white70),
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
                  _searchFood(_searchController.text);
                },
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _foods.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _foods[index]['name'],
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${_foods[index]['weight']}g',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${_foods[index]['kcal']} kcal',
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            ElevatedButton(
                              onPressed: () {
                                _authService.updateFoods(
                                  now,
                                  _foods[index]['name'],
                                  _foods[index]['kcal'],
                                  _foods[index]['weight'],
                                );
                              },
                              child: Icon(Icons.add, color: Colors.white),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[900],
                                padding: EdgeInsets.all(8),
                                shape: CircleBorder(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          FutureBuilder<List<Map<String, dynamic>>>(
            future: _fetchTodayFoods(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text('No foods consumed today.'));
              } else {
                final todayFoods = snapshot.data!;
                return Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Colors.orange[700],
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Consumed Foods for Today',
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: todayFoods.map((food) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Text(
                              '${food['name']} - ${food['kcal']} kcal - ${food['weight']}g',
                              style: TextStyle(
                                fontSize: 16.0,
                                color: Colors.black,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Total Calorie: $caloriesTake',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}*/


/*
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class CaloriePage extends StatefulWidget {
  @override
  _CaloriePageState createState() => _CaloriePageState();
}

class _CaloriePageState extends State<CaloriePage> {
  int caloriesTake = 0;
  int calories = 0;
  String date =' ';
  DateTime now = DateTime.now();
  final AuthService _authService = AuthService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  TextEditingController _searchController = TextEditingController();
  List<dynamic> _foods = [];

  void _searchFood(String query) async {
    final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
    final String url = 'https://api.collectapi.com/food/calories?query=$query';
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'authorization': 'apikey $apiKey',
        'content-type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['success']) {
        setState(() {
          _foods = data['result']?.map((food) {
            return {
              'name': food['name'] as String,
              'kcal': food['kcal'].toString(),
              'weight': food['weight'].toString(),
            };
          }).toList() ?? [];
        });
      } else {
        throw Exception('API request failed: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load foods: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTakeCaloriesAmount();
    _loadCaloriesAmount();
  }

  void _loadTakeCaloriesAmount() async {
    int? savedTakeCalories = await _authService.getUserTakeCaloriesAmount();
    if (savedTakeCalories != null) {
      setState(() {
        caloriesTake = savedTakeCalories;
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

  void _fetchFoodsData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DateTime today = DateTime.now();

        QuerySnapshot<Map<String, dynamic>> foodsSnapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Foods')
            .where('date', isEqualTo: today)
            .get();

        List<String> namefood = [];
        List<String> kcalfood = [];


        List<DateTime> dateList = [];
        DateTime currentDate = DateTime.now();
        for (int i = 6; i > 0; i--) {
          dateList.add(currentDate.subtract(Duration(days: i)));
        }
        dateList.add(currentDate);
      }
    } catch (e) {
      print('Error fetching heart rate data: $e');
    }
  }


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.amber[700],
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for a Food',
                          hintStyle: TextStyle(color: Colors.white70),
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
                  _searchFood(_searchController.text);
                },
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _foods.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _foods[index]['name'],
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${_foods[index]['weight']}g',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${_foods[index]['kcal']} kcal',
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            ElevatedButton(
                              onPressed: () {
                                _authService.updateFoods(
                                  now,
                                  _foods[index]['name'],
                                  _foods[index]['kcal'],
                                  _foods[index]['weight'],
                                );
                              },
                              child: Icon(Icons.add, color: Colors.white),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[900],
                                padding: EdgeInsets.all(8),
                                shape: CircleBorder(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.orange[700],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Consumed Foods for Today',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Total Calorie: $caloriesTake',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}*/






















/*/
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class CaloriePage extends StatefulWidget {
  @override
  _CaloriePageState createState() => _CaloriePageState();
}

class _CaloriePageState extends State<CaloriePage> {
  int caloriesTake = 0;
  int calories = 0;
  String date = ' ';
  DateTime now = DateTime.now();
  final AuthService _authService = AuthService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  TextEditingController _searchController = TextEditingController();
  List<dynamic> _foods = [];
  List<Map<String, dynamic>> _consumedFoods = [];

  void _searchFood(String query) async {
    final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
    final String url = 'https://api.collectapi.com/food/calories?query=$query';
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'authorization': 'apikey $apiKey',
        'content-type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['success']) {
        setState(() {
          _foods = data['result']?.map((food) {
            return {
              'name': food['name'] as String,
              'kcal': food['kcal'].toString(),
              'weight': food['weight'].toString(),
            };
          }).toList() ?? [];
        });
      } else {
        throw Exception('API request failed: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load foods: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTakeCaloriesAmount();
    _loadCaloriesAmount();
    _fetchFoodsData();
  }

  void _loadTakeCaloriesAmount() async {
    int? savedTakeCalories = await _authService.getUserTakeCaloriesAmount();
    if (savedTakeCalories != null) {
      setState(() {
        caloriesTake = savedTakeCalories;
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

  void _fetchFoodsData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DateTime today = DateTime.now();
        String formattedDate = DateFormat('yyyy-MM-dd').format(today);

        QuerySnapshot<Map<String, dynamic>> foodsSnapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Foods')
            .where('date', isEqualTo: formattedDate)
            .get();

        List<Map<String, dynamic>> consumedFoods = foodsSnapshot.docs.map((doc) {
          return {
            'foodName': doc['foodName'],
            'kcal': doc['kcal'],
          };
        }).toList();

        setState(() {
          _consumedFoods = consumedFoods;
        });
      }
    } catch (e) {
      print('Error fetching foods data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.amber[700],
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for a Food',
                          hintStyle: TextStyle(color: Colors.white70),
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
                  _searchFood(_searchController.text);
                },
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _foods.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _foods[index]['name'],
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '${_foods[index]['weight']}g',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${_foods[index]['kcal']} kcal',
                              style: TextStyle(
                                color: Colors.orange[900],
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            ElevatedButton(
                              onPressed: () {
                                _authService.updateFoods(
                                  now,
                                  _foods[index]['name'],
                                  _foods[index]['kcal'],
                                  _foods[index]['weight'],
                                );
                              },
                              child: Icon(Icons.add, color: Colors.white),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[900],
                                padding: EdgeInsets.all(8),
                                shape: CircleBorder(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.orange[700],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Consumed Foods for Today',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                ..._consumedFoods.map((food) {
                  return Text(
                    '${food['foodName']}: ${food['kcal']} kcal',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  );
                }).toList(),
                SizedBox(height: 8),
                Text(
                  'Total Calorie: $caloriesTake',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/


import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:homepage/widgets/custom_scaffold.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class CaloriePage extends StatefulWidget {
  @override
  _CaloriePageState createState() => _CaloriePageState();
}

class _CaloriePageState extends State<CaloriePage> {
  int caloriesTake = 0;
  int calories = 0;
  String date = ' ';
  DateTime now = DateTime.now();
  final AuthService _authService = AuthService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  TextEditingController _searchController = TextEditingController();
  List<dynamic> _foods = [];
  List<Map<String, dynamic>> _consumedFoods = [];

  void _searchFood(String query) async {
    final String apiKey = 'apikey 4q7elwqEYVkO6cuJnXQqLj:6pM9A9HS0p0tCeh6y1yaln';
    final String url = 'https://api.collectapi.com/food/calories?query=$query';
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'authorization': 'apikey $apiKey',
        'content-type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['success']) {
        setState(() {
          _foods = data['result']?.map((food) {
            return {
              'name': food['name'] as String,
              'kcal': food['kcal'].toString(),
              'weight': food['weight'].toString(),
            };
          }).toList() ?? [];
        });
      } else {
        throw Exception('API request failed: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load foods: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTakeCaloriesAmount();
    _loadCaloriesAmount();
    _fetchFoodsData();
  }

  void _loadTakeCaloriesAmount() async {
    int? savedTakeCalories = await _authService.getUserTakeCaloriesAmount();
    if (savedTakeCalories != null) {
      setState(() {
        caloriesTake = savedTakeCalories;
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

  void _fetchFoodsData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DateTime today = DateTime.now();
        String formattedDate = DateFormat('yyyy-MM-dd').format(today);

        QuerySnapshot<Map<String, dynamic>> foodsSnapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Foods')
            .where('date', isEqualTo: formattedDate)
            .get();

        List<Map<String, dynamic>> consumedFoods = foodsSnapshot.docs.map((doc) {
          return {
            'id': doc.id,
            'foodName': doc.get('foodName') ?? '',
            'kcal': doc.get('kcal') ?? '0',
          };
        }).toList();

        setState(() {
          _consumedFoods = consumedFoods;
        });
      }
    } catch (e) {
      print('Error fetching foods data: $e');
    }
  }

  Future<void> _deleteFood(String id) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).collection('Foods').doc(id).delete();
        _fetchFoodsData(); // Refresh the list
      }
    } catch (e) {
      print('Error deleting food: $e');
    }
  }

 void _increaseCalories(String kcal) {
  setState(() {
    // "481 kcal" gibi bir metni alıyoruz, ve sadece rakam içeren kısmı alıyoruz.
    String kcalNumber = kcal.replaceAll(RegExp(r'[^0-9]'), '');
    int temp = int.parse(kcalNumber);
    caloriesTake += temp;
    calories += temp;
    _authService.updateUserCaloriesAmount(calories);
    _authService.updateUserTakeCaloriesAmount(caloriesTake);
  });
 }

 void _decreaseCalories(String kcal) {
  setState(() {
    // "481 kcal" gibi bir metni alıyoruz, ve sadece rakam içeren kısmı alıyoruz.
    String kcalNumber = kcal.replaceAll(RegExp(r'[^0-9]'), '');
    int temp = int.parse(kcalNumber);
    caloriesTake -= temp;
    calories -= temp;
    _authService.updateUserCaloriesAmount(calories);
    _authService.updateUserTakeCaloriesAmount(caloriesTake);
  });
 }
 
  void _showConsumedFoodsDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.orange[700],
          title: Text('Consumed Foods for Today',style: TextStyle(color: Colors.white,fontSize: 16, fontWeight: FontWeight.bold)),
          content: Container(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _consumedFoods.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_consumedFoods[index]['foodName'] ?? '',style: TextStyle(color: Colors.white,fontSize: 14, fontWeight: FontWeight.bold),),
                  subtitle: Text('${_consumedFoods[index]['kcal'] ?? '0'} ',style: TextStyle(color: Colors.white,fontSize: 12, fontWeight: FontWeight.bold),),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.white),
                    onPressed: () {
                      _deleteFood(_consumedFoods[index]['id']);
                      _decreaseCalories(_consumedFoods[index]['kcal']);
                      Navigator.of(context).pop(); // Close the dialog
                    },
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close', style: TextStyle(color: Colors.white,fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.amber[700],
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Search for a Food',
                              hintStyle: TextStyle(color: Colors.white70),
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
                      _searchFood(_searchController.text);
                    },
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _foods.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(1),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  _foods[index]['name'],
                                  style: TextStyle(
                                    color: Colors.orange[900],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '${_foods[index]['weight']}g',
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${_foods[index]['kcal']} kcal',
                                  style: TextStyle(
                                    color: Colors.orange[900],
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 4),
                                ElevatedButton(
                                  onPressed: () {
                                    _increaseCalories(_foods[index]['kcal']);
                                    _authService.updateFoods(
                                      now,
                                      _foods[index]['name'],
                                      _foods[index]['kcal'],
                                      _foods[index]['weight'],
                                    ).then((_) {
                                      _fetchFoodsData(); // Refresh the list
                                    });
                                  },
                                  child: Icon(Icons.add, color: Colors.orange[900]),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    padding: EdgeInsets.all(8),
                                    shape: CircleBorder(),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          Positioned(
  bottom: 16,
  right: 16,
  child: SizedBox(
    width: 80,  // Adjust the width as needed
    height: 80, // Adjust the height as needed
    child: FloatingActionButton(
      onPressed: _showConsumedFoodsDialog,
      child: Icon(Icons.list, size: 30, color: Colors.white), // Adjust the icon size as needed
      backgroundColor: Colors.orange[700],
    ),
  ),
),
        ],
      ),
    );
  }
}
