import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:toc_toc/src/Utils/colors.dart';

class LoadingAnimated extends StatefulWidget{
  @override
  LoadingAnimatedState createState()=> LoadingAnimatedState();
}

class LoadingAnimatedState extends State<LoadingAnimated>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.blackText.withOpacity(0.5),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,

        child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[

                Container(
                  alignment: Alignment.bottomCenter,
                  height: 150,
                  width: 150,
                  child:  SpinKitThreeBounce(
                    color: CustomColors.blue,
                    size: 50.0,
                  ),
                ),

              ],
            )
        ),
      ),
    );
  }
}