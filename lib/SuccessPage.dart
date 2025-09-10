import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'main.dart';

class SuccessPage extends StatefulWidget {
  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  int Humi = 0;
  int Temp = 0;
  int Co2 = 0;
  int Ch4 = 0;
  int Voc = 0;
  String Co2Status = "Wait";
  String Ch4Status = "Wait";
  String VocStatus = "Wait";
  var time_status = "";

  @override
  void initState() {
    super.initState();
    fetchData();
    DateTime now = DateTime.now();
    int hour = now.hour;

    if (hour >= 5 && hour < 12) {
      time_status = 'Morning';
    } else if (hour >= 12 && hour < 17) {
      time_status = 'Afternoon';
    } else if (hour >= 17 && hour < 20) {
      time_status = 'Evening';
    } else {
      time_status = 'Night';
    }
  }

  Future<void> fetchData() async {
    // Make an HTTP GET request to the API
    final response =
        await http.get(Uri.parse('http://192.168.12.12:8001/dashboard/mob/'));

    // Check the status code to ensure the request was successful
    if (response.statusCode == 200) {
      // Decode the JSON response into a Map
      final Map<String, dynamic> data = json.decode(response.body);

      // Access the values in the Map using the keys
      final int humi = data['humi'];
      final int temp = data['temp'];
      final int ch4 = data['CH4'];
      final int co2 = data['CO2'];
      final int voc = data['VOC'];
      final String co2Status = data['co2_status'];
      final String ch4Status = data['ch4_status'];
      final String vocStatus = data['voc_status'];

      // Update the state with the new data
      setState(() {
        Humi = humi;
        Temp = temp;
        Ch4 = ch4;
        Co2 = co2;
        Voc = voc;
        Co2Status = co2Status;
        Ch4Status = ch4Status;
        VocStatus = vocStatus;
      });
    } else {
      // Handle the error case
      print('Failed to fetch data: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    // final List<String> enteredText =
    // ModalRoute.of(context)!.settings.arguments as List<String>;

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Dashboard')),
        automaticallyImplyLeading: false,
      ),
      body: Container(
        color: Colors.black87,
        child: Column(
          children: [
            Row(
                // crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    // autogroupfufjPjN (GQkrkG9dVqjanvXpajFUfJ)
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 10),
                    width: 326,
                    height: 195,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12 * 1),
                      gradient: LinearGradient(
                        begin: Alignment(0, -1),
                        end: Alignment(0, 1),
                        colors: <Color>[Color(0xff7cb6f9), Color(0x960477ff)],
                        stops: <double>[0, 1],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          // group21EV6 (204:74)
                          left: 45,
                          top: 34,
                          child: Container(
                            width: 72,
                            height: 43,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  // group20weQ (204:70)
                                  margin: EdgeInsets.fromLTRB(11, 0, 12, 3),
                                  width: double.infinity,
                                  height: 27,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        // c4yv (204:59)
                                        left: 0 * 1,
                                        top: 0 * 1,
                                        child: Align(
                                          child: SizedBox(
                                            width: 49 * 1,
                                            height: 27 * 1,
                                            child: FittedBox(
                                              child: Text(
                                                '${Temp} C',
                                                style: GoogleFonts.inter(
                                                  //'Inter',
                                                  fontSize: 22 * 1,
                                                  fontWeight: FontWeight.w600,
                                                  height: 1.2125 * 1 / 1,
                                                  color: Color(0xffffffff),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        // ellipse6Zvg (204:61)
                                        left: 27 * 1,
                                        top: 4 * 1,
                                        child: Align(
                                          child: SizedBox(
                                            width: 6 * 1,
                                            height: 6 * 1,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        3 * 1),
                                                border: Border.all(
                                                    color: Color(0xffffffff)),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                FittedBox(
                                  child: Text(
                                    // temperatureHLt (204:55)
                                    'TEMPERATURE',
                                    style: GoogleFonts.inter(
                                      //'Inter',
                                      fontSize: 10 * 1,
                                      fontWeight: FontWeight.w300,
                                      height: 1.2125 * 1 / 1,
                                      color: Color(0xffffffff),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          // group22DEY (204:75)
                          left: 221 * 1,
                          top: 34 * 1,
                          child: Container(
                            width: 49,
                            height: 43,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  // YGp (204:64)
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 3),
                                  child: FittedBox(
                                    child: Text(
                                      "$Humi",
                                      style: GoogleFonts.inter(
                                        //'Inter',
                                        fontSize: 22 * 1,
                                        fontWeight: FontWeight.w600,
                                        height: 1.2125 * 1 / 1,
                                        color: Color(0xffffffff),
                                      ),
                                    ),
                                  ),
                                ),
                                FittedBox(
                                  child: Text(
                                    // humidityTPn (204:56)
                                    'HUMIDITY',
                                    style: GoogleFonts.inter(
                                      //'Inter',
                                      fontSize: 10 * 1,
                                      fontWeight: FontWeight.w300,
                                      height: 1.2125 * 1 / 1,
                                      color: Color(0xffffffff),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          // group23C6U (204:76)
                          left: 36 * 1,
                          top: 113 * 1,
                          child: Container(
                            width: 93 * 1,
                            height: 44 * 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  // ppmWsr (204:67)
                                  margin: EdgeInsets.fromLTRB(
                                      0 * 1, 0 * 1, 0 * 1, 4 * 1),
                                  child: FittedBox(
                                    child: Text(
                                      '${Co2}PPM',
                                      style: GoogleFonts.inter(
                                        //'Inter',
                                        fontSize: 22 * 1,
                                        fontWeight: FontWeight.w600,
                                        height: 1.2125 * 1 / 1,
                                        color: Color(0xffffffff),
                                      ),
                                    ),
                                  ),
                                ),
                                FittedBox(
                                  child: Text(
                                    // carbondioxide3Mz (204:57)
                                    'CARBON DI OXIDE',
                                    style: GoogleFonts.inter(
                                      //'Inter',
                                      fontSize: 10 * 1,
                                      fontWeight: FontWeight.w300,
                                      height: 1.2125 * 1 / 1,
                                      color: Color(0xffffffff),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          // group24acp (204:77)
                          left: 202 * 1,
                          top: 113 * 1,
                          child: Container(
                            width: 86 * 1,
                            height: 44 * 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  // ppmvAt (204:69)
                                  margin: EdgeInsets.fromLTRB(
                                      0 * 1, 0 * 1, 1 * 1, 4 * 1),
                                  child: FittedBox(
                                    child: Text(
                                      '${Ch4}PPM',
                                      style: GoogleFonts.inter(
                                        //'Inter',
                                        fontSize: 22 * 1,
                                        fontWeight: FontWeight.w600,
                                        height: 1.2125 * 1 / 1,
                                        color: Color(0xffffffff),
                                      ),
                                    ),
                                  ),
                                ),
                                FittedBox(
                                  child: Text(
                                    // flammablegasSf2 (204:58)
                                    'FLAMMABLE GAS',
                                    style: GoogleFonts.inter(
                                      //'Inter',
                                      fontSize: 10 * 1,
                                      fontWeight: FontWeight.w500,
                                      height: 1.2125 * 1 / 1,
                                      color: Color(0xffffffff),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          // line2C8Q (204:71)
                          left: 0 * 1,
                          top: 97 * 1,
                          child: Align(
                            child: SizedBox(
                              width: 325 * 1,
                              height: 1 * 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0x4cffffff),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          // line3W96 (204:72)
                          left: 162,
                          top: 0,
                          child: Align(
                            child: SizedBox(
                              width: 1 * 1,
                              height: 195 * 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0x4cffffff),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
            Container(
              // autogroupdwsqFkk (GQksJ5Zwu8kMSddTEadwSQ)
              margin: EdgeInsets.fromLTRB(0 * 1, 0 * 1, 0 * 1, 11 * 1),
              padding: EdgeInsets.fromLTRB(116 * 1, 21 * 1, 117 * 1, 21 * 1),
              width: 326 * 1,
              height: 86 * 1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12 * 1),
                gradient: LinearGradient(
                  begin: Alignment(0, -1),
                  end: Alignment(0, 1),
                  colors: <Color>[Color(0xff3290ff), Color(0x960477ff)],
                  stops: <double>[0, 1],
                ),
              ),
              child: Container(
                // group38WRn (207:6)
                width: double.infinity,
                height: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      // ppm3Ap (207:9)
                      margin: EdgeInsets.fromLTRB(0 * 1, 0 * 1, 0 * 1, 4 * 1),
                      child: FittedBox(
                        child: Text(
                          '${Voc}PPM',
                          style: GoogleFonts.inter(
                            //'Inter',
                            fontSize: 22 * 1,
                            fontWeight: FontWeight.w600,
                            height: 1.2125 * 1 / 1,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      // voctoxicgaswmz (207:7)
                      margin: EdgeInsets.fromLTRB(0 * 1, 0 * 1, 3 * 1, 0 * 1),
                      child: FittedBox(
                        child: Text(
                          'VOC (TOXIC GAS)',
                          style: GoogleFonts.inter(
                            //'Inter',
                            fontSize: 10 * 1,
                            fontWeight: FontWeight.w300,
                            height: 1.2125 * 1 / 1,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(35, 0, 0, 0),
              width: double.infinity,
              height: 16 * 1,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.add_location,
                        size: 15,
                        color:
                            Colors.blue, // Replace with the size of your choice
                      ),
                      SizedBox(width: 8),
                      FittedBox(
                          child: Text("Steps Tower, Banani",
                              style: TextStyle(color: Colors.white54))),
                    ],
                  ),
                  Container(
                    width: 20,
                  ),
                  Row(
                    children: const [
                      Icon(
                        Icons.refresh_outlined,
                        size: 15,
                        color:
                            Colors.blue, // Replace with the size of your choice
                      ),
                      SizedBox(width: 8),
                      FittedBox(
                          child: Text(
                        "8 mins ago",
                        style: TextStyle(color: Colors.white54),
                      ))
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: Column(
                // set to start
                children: [
                  SizedBox(height: 10),
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 0, 0, 14),
                    child: FittedBox(
                      child: Text(
                        'Floor',
                        style: GoogleFonts.inter(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                          height: 1.2125,
                          color: Color(0xffdedede),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(35, 0, 17, 12),
                    width: double.infinity,
                    height: 44,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(0, 0, 22, 0),
                          width: 152,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xff2c86f0),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Center(
                            child: FittedBox(
                              child: Text(
                                'FLOOR 1 ',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  height: 1.2125 / 1,
                                  color: Color(0xffffffff),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 152,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xff2c86f0),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Center(
                            child: FittedBox(
                              child: Text(
                                'FLOOR 2',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  height: 1.2125,
                                  color: Color(0xffffffff),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(0, 0, 0, 14),
              child: FittedBox(
                child: Text(
                  'Routines',
                  style: GoogleFonts.inter(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    height: 1.2125,
                    color: Color(0xffdedede),
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(35, 0, 0, 0),
              width: 410,
              height: 100,
              child: Row(
                  // crossAxisAlignment:  CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
// group35y3n (205:114)
                      margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                      padding: EdgeInsets.fromLTRB(23, 21, 21, 18),
                      width: 140,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xff0477ff)),
                        color: Color(0xff2c86f0),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
// group43FGC (207:62)
                            margin: EdgeInsets.fromLTRB(0, 0, 2, 0.79),
                            width: 45,
                            height: 29.21,
                            child: Image.asset(
                              'assets/images/Group52.png',
                            ),
                          ),
                          FittedBox(
                            child: Text(
                              "${time_status}",
                              style: GoogleFonts.inter(
// 'Inter',
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Color(0xffffffff),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MyHomePage()),
                            (route) => true);
                      },
                      child: Container(
                        // group36Y56 (205:117)
                        margin: EdgeInsets.fromLTRB(0, 0, 30, 0),
                        padding: EdgeInsets.fromLTRB(29, 24, 27, 18),
                        width: 140,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xff99c8ff),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              // group44dMS (207:77)
                              margin: EdgeInsets.fromLTRB(5, 0, 0, 2),
                              width: 25,
                              height: 25,
                              child: Image.asset(
                                'assets/images/Out_Icon.png',
                              ),
                            ),
                            FittedBox(
                              child: Text(
                                // imoutM2Y (205:119)
                                'I’m Out',
                                style: GoogleFonts.inter(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2125,
                                  color: Color(0xffa5a5a5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),
            ),
          ],
        ),
      ),
    );
  }
}
