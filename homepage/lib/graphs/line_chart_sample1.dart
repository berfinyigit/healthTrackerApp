import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:homepage/services/auth_service.dart';
import 'package:intl/intl.dart';

class _LineChart extends StatelessWidget {
  const _LineChart({required this.isShowingMainData, required this.heartUpper, required this.heartLower, required this.dates});

  final bool isShowingMainData;
  final List<int> heartUpper;
  final List<int> heartLower;
  final List<String> dates;

  @override
  Widget build(BuildContext context) {
    return LineChart(
      isShowingMainData ? sampleData1 : sampleData2,
      duration: const Duration(milliseconds: 250),
    );
  }

  LineChartData get sampleData1 => LineChartData(
        lineTouchData: lineTouchData1,
        gridData: gridData,
        titlesData: titlesData1,
        borderData: borderData,
        lineBarsData: lineBarsData1,
        minX: 0,
        maxX: 6,
        maxY: 200,
        minY: 0,
      );

  LineChartData get sampleData2 => LineChartData(
        lineTouchData: lineTouchData2,
        gridData: gridData,
        titlesData: titlesData2,
        borderData: borderData,
        minX: 0,
        maxX: 6,
        maxY: 200,
        minY: 0,
      );

  /*LineTouchData get lineTouchData1 => LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (touchedSpot) => Color.fromARGB(255, 95, 92, 153),
        
          getTooltipItems: (List<LineBarSpot> touchedSpots) {
            return touchedSpots.map((LineBarSpot touchedSpot) {
              final flSpot = touchedSpot;
              final x = flSpot.x.toInt();
              return LineTooltipItem(
                '${dates[x]}\nUpper: ${heartUpper[x]}\nLower: ${heartLower[x]}',
                const TextStyle(color: Colors.white),
              );
            }).toList();
          },
        ),
      );*/
  LineTouchData get lineTouchData1 => LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (touchedSpot) => Color.fromARGB(255, 95, 92, 153),
      
        ),
      );      
      

  FlTitlesData get titlesData1 => FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        leftTitles: AxisTitles(
          sideTitles: leftTitles(),
        ),
      );

  List<LineChartBarData> get lineBarsData1 => [
        lineChartBarData(heartUpper, Colors.red[900]!),
        lineChartBarData(heartLower, Colors.white),
      ];

  LineTouchData get lineTouchData2 => const LineTouchData(
        enabled: false,
      );

  FlTitlesData get titlesData2 => FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        leftTitles: AxisTitles(
          sideTitles: leftTitles(),
        ),
      );

  LineChartBarData lineChartBarData(List<int> data, Color color) {
    return LineChartBarData(
      isCurved: true,
      color: color,
      barWidth: 8,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(show: false),
      spots: List.generate(data.length, (index) => FlSpot(index.toDouble(), data[index].toDouble())),
    );
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    String text;
    switch (value.toInt()) {
      case 50:
        text = '50';
        break;
      case 100:
        text = '100';
        break;
      case 150:
        text = '150';
        break;
      case 200:
        text = '200';
        break;
      default:
        return Container();
    }

    return Text(text, style: style, textAlign: TextAlign.center);
  }

  SideTitles leftTitles() => SideTitles(
        getTitlesWidget: leftTitleWidgets,
        showTitles: true,
        interval: 50,
        reservedSize: 40,
      );

  FlGridData get gridData => const FlGridData(show: false);

  FlBorderData get borderData => FlBorderData(
        show: true,
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.5), width: 4),
          left: const BorderSide(color: Colors.transparent),
          right: const BorderSide(color: Colors.transparent),
          top: const BorderSide(color: Colors.transparent),
        ),
      );
}

class LineChartSample1 extends StatefulWidget {
  const LineChartSample1({super.key});

  @override
  State<StatefulWidget> createState() => LineChartSample1State();
}

class LineChartSample1State extends State<LineChartSample1> {
  late bool isShowingMainData;
  final AuthService _authService = AuthService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  int top = 0;
  int bottom = 0;

  List<int> heartUpper = [];
  List<int> heartLower = [];
  List<String> dates = [];

  @override
  void initState() {
    super.initState();
    isShowingMainData = true;
    _loadTopAmount();
    _loadBottomAmount();
    _fetchHeartRateData();
  }

  void _fetchHeartRateData() async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {
        DateTime today = DateTime.now();
        DocumentSnapshot<Map<String, dynamic>> personSnapshot = await _firestore.collection('Person').doc(user.uid).get();

        int todayHeartUpper = personSnapshot.data()?['heartUpper'] ?? 0;
        int todayHeartLower = personSnapshot.data()?['heartLower'] ?? 0;

        DateTime sixDaysAgo = today.subtract(Duration(days: 6));
        String sixDaysAgoString = DateFormat('yyyy-MM-dd').format(sixDaysAgo);

        QuerySnapshot<Map<String, dynamic>> trackerSnapshot = await _firestore
            .collection('Person')
            .doc(user.uid)
            .collection('Tracker')
            .where('date', isGreaterThanOrEqualTo: sixDaysAgoString)
            .get();

        Map<String, int> upperData = {};
        Map<String, int> lowerData = {};

        trackerSnapshot.docs.forEach((doc) {
          upperData[doc['date']] = doc['heartUpper'];
          lowerData[doc['date']] = doc['heartLower'];
        });

        // Tarih listesi oluştur
        List<DateTime> dateList = [];
        DateTime currentDate = DateTime.now();
        for (int i = 6; i > 0; i--) {
          dateList.add(currentDate.subtract(Duration(days: i)));
        }
        dateList.add(currentDate);

        // Heart rate verilerini tarih listesine göre düzenle
        List<int> updatedUpperAmounts = dateList.map<int>((date) {
          String dateString = DateFormat('yyyy-MM-dd').format(date);
          return upperData[dateString] ?? (date == currentDate ? todayHeartUpper : 0);
        }).toList();

        List<int> updatedLowerAmounts = dateList.map<int>((date) {
          String dateString = DateFormat('yyyy-MM-dd').format(date);
          return lowerData[dateString] ?? (date == currentDate ? todayHeartLower : 0);
        }).toList();

        setState(() {
          heartUpper = updatedUpperAmounts;
          heartLower = updatedLowerAmounts;
          dates = dateList.map((date) => DateFormat('yyyy-MM-dd').format(date)).toList();
        });
      }
    } catch (e) {
      print('Error fetching heart rate data: $e');
    }
  }

  Future<void> _loadTopAmount() async {
    int? amount = await _authService.getUserHeartUpper();
    setState(() {
      top = amount ?? 0;
    });
  }

  Future<void> _loadBottomAmount() async {
    int? amount = await _authService.getUserHeartLower();
    setState(() {
      bottom = amount ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.23,
      child: Stack(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(
                height: 37,
              ),
              const Text(
                'Heart Rhytm',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 37,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right:30, left: 30),
                  child: _LineChart(
                    isShowingMainData: isShowingMainData,
                    heartUpper: heartUpper,
                    heartLower: heartLower,
                    dates: dates,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ],
      ),
    );
  }



}

