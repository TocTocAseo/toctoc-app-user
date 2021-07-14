import 'package:flutter/material.dart';
import 'package:toc_toc/src/Utils/colors.dart';

class Loading extends StatefulWidget{
  @override
  LoadingState createState()=> LoadingState();
}

class LoadingState extends State<Loading>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.white.withOpacity(0.0),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
      ),
    );
  }
}