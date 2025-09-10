import 'dart:convert';
// import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_house/SuccessPage.dart';




void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      home: MyHomePage(),

      routes: {
        '/success': (context) => SuccessPage(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passController = TextEditingController();
  // String _connectionStatus = 'Unknown';

  @override
  void initState() {
    super.initState();
    // Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
    //   setState(() {
    //     _connectionStatus = result.toString();
    //   });
    // });
  }

  Future<void> login() async {
print("-+------------------");
    // if (_connectionStatus != 'ConnectivityResult.none') {
      final String apiUrl = "http://192.168.12.12:8001/login_validate/mbo/";
      final response = await http.post(Uri.parse(apiUrl),
          body: {
        "username": usernameController.text,
        "pass": passController.text
        });
      print(response);
      final data = json.decode(response.body);
      print("Data Bahire::  $data");
      // if (response.statusCode == 200) {
      if (data['status']) {
        print("Login successful");
        print("Data Asche ::  $data");
        // Clear text fields
        usernameController.clear();
        passController.clear();
        Navigator.pushNamed(context, '/success',);
      }
      else {
        print("Login failed,");

        await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Login failed"),
              content: Text("Incorrect User Name or Password"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text("OK"),
                ),
              ],
            );
          },
        );

        // Clear text fields
        usernameController.clear();
        passController.clear();
      }
    // }
    // else {
    //   await showDialog(
    //     context: context,
    //     builder: (BuildContext context) {
    //       return AlertDialog(
    //         title: Text("No Internet"),
    //         content: Text("Please check your internet connection."),
    //         actions: [
    //           TextButton(
    //             onPressed: () {
    //               Navigator.of(context).pop();
    //             },
    //             child: Text("OK"),
    //           ),
    //         ],
    //       );
    //     },
    //   );
    // }
  }



  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/image_012 1.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),


                Positioned(
                    left: 16.0,
                    bottom: 16.0,
                    child: Column(
                      children: [

                        Container(
                          margin:  EdgeInsets.fromLTRB(27, 0, 0, 0),
                          width:  205,
                          height:  107,
                          child:
                          Stack(
                            children:  [
                              Positioned(
// smartyrp (203:24)
                                left:  0,
                                top:  0,
                                child:
                                Align(
                                  child:
                                  SizedBox(
                                    width:  107,
                                    height:  34,
                                    child:
                                    FittedBox(
                                      fit: BoxFit.contain,
                                      child: Text(
                                        'SMART ',
                                        style:  GoogleFonts.inter (
// 'Inter',
                                          fontSize:  28,
                                          fontWeight:  FontWeight.w500,
                                          height:  1.2125,
                                          color:  Color(0xffffffff),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left:  0,
                                top:  24,
                                child:
                                Align(
                                  child:
                                  SizedBox(
                                    width:  205,
                                    height:  83,
                                    child:
                                    FittedBox(
                                      fit: BoxFit.contain,
                                      child: Text(
                                        'HOME',
                                        style:  GoogleFonts.inter (
                                          fontSize:  68,
                                          fontWeight:  FontWeight.w500,
                                          height:  1.2125,
                                          color:  Color(0xffffffff),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.black87, // background color
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.only(top: 16.0, bottom: 16.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Sign Into \nManage Your Device & Accessory',
                            style: TextStyle(

                              color: Colors.blue[900],
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                        ),
                      ),

                      SizedBox(height: 10),

                      Container(
                        padding: EdgeInsets.all(16.0),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                              TextFormField(
                                controller: usernameController,
                                decoration: InputDecoration(
                                  labelText: 'User Name',
                                  labelStyle: TextStyle(color: Colors.white),
                                  hintStyle: TextStyle(color: Colors.white),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                  ),
                                ),
                                style: TextStyle(color: Colors.white),
                                validator: (value) {
                                  if (value?.isEmpty?? true) {
                                    return 'Please enter your username';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 16.0),
                              TextFormField(
                                controller: passController,
                                obscureText: true,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  labelStyle: TextStyle(color: Colors.white),
                                  hintStyle: TextStyle(color: Colors.white),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                  ),
                                ),
                                style: TextStyle(color: Colors.white),
                                validator: (value) {
                                  if (value?.isEmpty?? true) {
                                    return 'Please enter your pass';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 16.0),
                              ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState?.validate()?? false) {
                                    login();
                                  }
                                },
                                child: Text('Login'),
                              ),
                            ],
                          ),
                        ),
                      ),


                      Text("Don't have an account yet?",style: TextStyle(color: Colors.blueGrey),),
                      SizedBox(height: 10),
                      Text("Do't have an account?",style: TextStyle(color: Colors.blueGrey,decoration:TextDecoration.underline ),)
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