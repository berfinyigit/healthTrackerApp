
import 'package:flutter/material.dart';
import 'package:homepage/graphs/line_chart_sample1.dart';
import 'package:homepage/home.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:homepage/widgets/custom_scaffold.dart';

class HeartPage extends StatefulWidget {
  const HeartPage({Key? key}) : super(key: key);

  @override
  _HeartPageState createState() => _HeartPageState();
}

class _HeartPageState extends State<HeartPage> {
  final TextEditingController _topController = TextEditingController();
  final TextEditingController _bottomController = TextEditingController();  
  int top = 0;
  int bottom = 0;
  int toplevel = 0;
  int bottomlevel = 0;
  bool showCongratulations = true;
  final AuthService _authService = AuthService();
  

  @override
  void initState() {
    super.initState();
    _calculateRecommended();
    _loadTopAmount();
    _loadBottomAmount();
    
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
      }else{
        toplevel = 120;
        bottomlevel = 80;        
      }
    }); 
  }

  void _loadTopAmount() async {
    int? savedTop = await _authService.getUserHeartUpper();
    if (savedTop != null) {
      setState(() {
        top = savedTop;
        _topController.text = savedTop.toString();
      });
    }
  }

  void _loadBottomAmount() async {
    int? savedBottom = await _authService.getUserHeartLower();
    if (savedBottom != null) {
      setState(() {
        bottom = savedBottom;
        _bottomController.text = savedBottom.toString();
      });
    }
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.orange[700],
          content: Text(
            'bpm values saved',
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
      child: ListView(
        //crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 300,
            child: LineChartSample1(), // Place the BarChartSample1 here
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
                    color:  Colors.orange[800],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top:10),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.all(5),
                  child:  Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //Icon(Icons.accessibility_new, size: 50, color: Colors.amber[900]),
                    Icon(Icons.monitor_heart_outlined, size: 50, color: Colors.orange[800]),
                
                  ],
                  ),
                ),                 
                const SizedBox(height:0), 
                Container(
                  margin: const EdgeInsets.only(top:40),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.all(5),
                  child: Text(
                    'Your heart rhythm should be between $bottomlevel - $toplevel ',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black45,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.bold
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),        
                Container(
                  margin: const EdgeInsets.only(top: 0),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.all(5),
                  child: Text(
                    'Your bpm range today is $bottom - $top',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.orange[800],
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.bold
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),     
                const SizedBox(height:30),                      
                Container(
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black12,
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: TextField(
                                controller: _bottomController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Lower bpm',
                                  hintStyle: TextStyle(color: Colors.orange[800], fontSize: 14.0),
                                  border: InputBorder.none,
                                ),
                              ),
                              
                            ),
                            
                          ),
                          
                        ),
                        
                      ),  
                                       
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black12,
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: TextField(
                                controller: _topController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Upper bpm',
                                  hintStyle: TextStyle(color: Colors.orange[800], fontSize: 14.0),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                       setState(() {
                         top = int.tryParse(_topController.text) ?? 0;
                         bottom = int.tryParse(_bottomController.text) ?? 0;
                       });
                      if(top>=bottom && top>40 && top<=200 && bottom>40 && bottom<=200){
                     ;                        
                        _authService.updateUserHeartUpper(top);
                        _authService.updateUserHeartLower(bottom);
                        _showSuccessDialog(context);
                      }else{
                        top=0;
                        bottom=0;
                        ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                        content: Text('Please enter invalid values.'),
                              ),
                        );                        
                      }
                  
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),                          
                    child: const Text('Save',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 50),                  
              ],
            ),
          ),
        ],
      ),
    );
  }
}




