import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart'; 

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<User?> signIn(String email, String password) async {
    try {
      var user = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return user.user;
    } catch (e) {
      print("Error: $e");

      if (e is FirebaseAuthException && e.code == 'wrong-password') {
        return null;
      }

      return null;
    }
  }

  signOut() async {
    return await _auth.signOut();
  }

 Future<User?> createPerson(
  String name,
  String email,
  String password,
  String age,
  String weight,
  String height,
 ) async {
  try {
    int ageInt = int.tryParse(age) ?? 0;
    int weightInt = int.tryParse(weight) ?? 0;
    int heightInt = int.tryParse(height) ?? 0;

    var userCredential = await _auth.createUserWithEmailAndPassword(
      email: email, 
      password: password,
    );

    DateTime initialLoginDate = DateTime.now();

    await _firestore.collection("Person").doc(userCredential.user!.uid).set({
      'userName': name,
      'email': email,
      'age': ageInt,
      'weight': weightInt,
      'height': heightInt,
      'lastResetDate': DateFormat('yyyy-MM-dd').format(initialLoginDate),

    });

    await sendEmailVerification();

    return userCredential.user;
  } catch (e) {
    print("Error: $e");

    if (e is FirebaseAuthException) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('This email already exists.');
      } else {
        print('An error occurred while creating the user.');
      }
    }

    return null;
  }
 }

 Future<User?> updatePerson(
  String password,
  String age,
  String weight,
  String height,
 ) async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      int ageInt = int.tryParse(age) ?? 0;
      int weightInt = int.tryParse(weight) ?? 0;
      int heightInt = int.tryParse(height) ?? 0;

      // Kullanıcının kimlik bilgilerini güncelle
      await user.updatePassword(password);

      // Kullanıcının profil verilerini güncelle
      await _firestore.collection("Person").doc(user.uid).update({
        'age': ageInt,
        'weight': weightInt,
        'height': heightInt,
      });

      return user;
    } else {
      // Kullanıcı oturum açmamışsa hata döndür
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'User not found.',
      );
    }
  } catch (e) {
    print("Error: $e");
    return null;
  }
 }

  Future<String?> getUserName() async {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await FirebaseFirestore.instance.collection('Person').doc(user.uid).get();
      return snapshot.data()?['userName'];
    }
    return null;
  } 


 Future<double?> getUserRecommendedWater() async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await _firestore.collection('Person').doc(user.uid).get();
      if (snapshot.exists) {
        return snapshot.data()?['recommendedWater'] as double?;
      }
    }
  } catch (e) {
    print('error: $e');
  }
  return null;
 }
  Future<void> updateUserRecommendedWater(double newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'recommendedWater': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }
 Future<double?> getUserRecommendedCalories() async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await _firestore.collection('Person').doc(user.uid).get();
      if (snapshot.exists) {
        return snapshot.data()?['recommendedCalories'] as double?;
      }
    }
  } catch (e) {
    print('error: $e');
  }
  return null;
 }
  Future<void> updateUserRecommendedCalories(double newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'recommendedCalories': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }
 Future<double?> getUserRecommendedSleep() async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await _firestore.collection('Person').doc(user.uid).get();
      if (snapshot.exists) {
        return snapshot.data()?['recommendedSleep'] ;
      }
    }
  } catch (e) {
    print('error: $e');
  }
  return null;
 }
  Future<void> updateUserRecommendedSleep(double newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'recommendedSleep': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }  
 Future<double?> getUserRecommendedSteps() async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await _firestore.collection('Person').doc(user.uid).get();
      if (snapshot.exists) {
        return snapshot.data()?['recommendedSteps'] as double?;
      }
    }
  } catch (e) {
    print('error: $e');
  }
  return null;
 }
  Future<void> updateUserRecommendedSteps(double newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'recommendedSteps': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }

  Future<void> sendEmailVerification() async {
    try {
      User? user = _auth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        print('Email sended');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

 Future<void> resetPassword(String email) async {
  try {
    await _auth.sendPasswordResetEmail(email: email);
    print('Email sent.');
  } catch (e) {
    print('Error: $e');
    throw e; 
  }
 }

 Future<String?> getUserId() async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      return user.uid;
    }
  } catch (e) {
    print('error: $e');
  }
  return null;
 }




  Future<String?> getUserWeight() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['weight'].toString();
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }



  Future<int?> getUserWaterAmount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['water'];
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<void> updateUserWaterAmount(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'water': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }


  Future<String?> getLastResetDate() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['lastResetDate'];
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  

  Future<void> updateLastResetDate(DateTime date) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'lastResetDate': DateFormat('yyyy-MM-dd').format(date)});
      }
    } catch (e) {
      print('error: $e');
    }
  }  

  Future<void> updateTracker(DateTime date, int waterAmount, int sleepAmount, int stepsAmount, int caloriesAmount,int top, int bottom, int caloriesLostAmount, int caloriesTakeAmount) async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      // Alt koleksiyon referansı
      CollectionReference TrackerCollection = _firestore.collection('Person').doc(user.uid).collection('Tracker');

      // Belge oluştur
      await TrackerCollection.doc(date.toString()).set({
        'date': DateFormat('yyyy-MM-dd').format(date),
        'waterAmount': waterAmount,
        'sleepAmount': sleepAmount,
        'stepsAmount': stepsAmount,
        'caloriesAmount':caloriesAmount,
        'caloriesLostAmount':caloriesLostAmount,
        'caloriesTakeAmount':caloriesLostAmount,
        'heartUpper': top, 
        'heartLower': bottom,



      });
    }
  } catch (e) {
    print('error: $e');
  }
 }

  /*Future<void> updateFoods(DateTime date, String name, String kcal, String weight) async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      // Alt koleksiyon referansı
      CollectionReference FoodsCollection = _firestore.collection('Person').doc(user.uid).collection('Foods');

      // Belge oluştur
      await FoodsCollection.doc(name).set({
        'date': DateFormat('yyyy-MM-dd').format(date),
        'foodName': name,
        'kcal': kcal,
        'weight': weight,


      });
    }
  } catch (e) {
    print('error: $e');
  }
 } */

Future<void> updateFoods(DateTime date, String name, String kcal, String weight) async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      // Alt koleksiyon referansı
      CollectionReference foodsCollection = _firestore.collection('Person').doc(user.uid).collection('Foods');

      // Belgeye başvurun (referans alın)
      DocumentReference foodDocRef = foodsCollection.doc(name);

      // Mevcut belgeyi alın
      DocumentSnapshot foodDoc = await foodDocRef.get();

      if (foodDoc.exists) {
        String existingWeightStr = foodDoc.get('weight');
        double existingWeight = double.tryParse(existingWeightStr) ?? 0;
        double newWeight = existingWeight + double.parse(weight);

        String existingkcalStr = foodDoc.get('kcal');
        double existingkcal = double.tryParse(existingkcalStr) ?? 0;
        double newkcal = existingkcal + double.parse(kcal);

        print('Existing weight: $existingWeightStr, New weight: $newWeight');
        print('Existing kcal: $existingkcalStr, New kcal: $newkcal');

        await foodDocRef.update({
          'weight': newWeight.toString(),
          'kcal': newkcal.toString(),

        });

        print('Updated successfully');
      } else {
        // Belge mevcut değilse, yeni belge oluştur
        await foodDocRef.set({
          'date': DateFormat('yyyy-MM-dd').format(date),
          'foodName': name,
          'kcal': kcal,
          'weight': weight,
        });

        print('Document created successfully');
      }
    }
  } catch (e) {
    print('Error: $e');
  }
}




  Future<String?> getUserAge() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['age'].toString();
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<int?> getUserSleepAmount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['sleep'];
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<void> updateUserSleepAmount(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'sleep': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }

  Future<String?> getUserHeight() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['height'].toString();
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<int?> getUserStepsAmount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['steps'];
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<void> updateUserStepsAmount(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'steps': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }

  Future<int?> getUserLostCaloriesAmount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['caloriesLost'];
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<void> updateUserLostCaloriesAmount(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'caloriesLost': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }  

    Future<int?> getUserTakeCaloriesAmount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['caloriesTake'];
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<void> updateUserTakeCaloriesAmount(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'caloriesTake': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  } 

  Future<int?> getUserCaloriesAmount() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DocumentSnapshot<Map<String, dynamic>> snapshot =
            await _firestore.collection('Person').doc(user.uid).get();
        if (snapshot.exists) {
          return snapshot.data()?['calories'];
        }
      }
    } catch (e) {
      print('error: $e');
    }
    return null;
  }

  Future<void> updateUserCaloriesAmount(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'calories': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }    


  getCurrentUser() {} 





 Future<int?> getUserHeartUpper() async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await _firestore.collection('Person').doc(user.uid).get();
      if (snapshot.exists) {
        return snapshot.data()?['heartUpper'] as int?;
      }
    }
  } catch (e) {
    print('error: $e');
  }
  return null;
 }
  Future<void> updateUserHeartUpper(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'heartUpper': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }

 Future<int?> getUserHeartLower() async {
  try {
    User? user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await _firestore.collection('Person').doc(user.uid).get();
      if (snapshot.exists) {
        return snapshot.data()?['heartLower'] as int?;
      }
    }
  } catch (e) {
    print('error: $e');
  }
  return null;
 }
  Future<void> updateUserHeartLower(int newAmount) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Person').doc(user.uid).update({'heartLower': newAmount});
      }
    } catch (e) {
      print('error: $e');
    }
  }  





}
