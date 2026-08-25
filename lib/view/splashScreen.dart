

import 'dart:async';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:flutter/material.dart';
import 'package:news_app/view/homescreen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 5),()=> Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Homescreen())));
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height*1;
    final width= MediaQuery.sizeOf(context).width*1;
    return Scaffold(
      body:
        Container(
          child : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children :[
              SvgPicture.asset('images/apxicon.svg', width: MediaQuery.of(context).size.width*.7,
                height: height*.2,),
              SizedBox(height: height * 0.04 ,),
              SvgPicture.asset('images/apx.svg', width: MediaQuery.of(context).size.width*.5,
                height: height*.1,),



              SizedBox(height: height*0.04,),
              SpinKitChasingDots(color: Colors.red,size: 40,),

            ]
          )
        )

    );
  }
}
