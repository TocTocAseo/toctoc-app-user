import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:toc_toc/src/Utils/colors.dart';

class BookingHomeCustomServiceConfirmationPage extends StatefulWidget {
  @override
  _BookingHomeCustomServiceConfirmationPageState createState() =>
      _BookingHomeCustomServiceConfirmationPageState();
}

class _BookingHomeCustomServiceConfirmationPageState
    extends State<BookingHomeCustomServiceConfirmationPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: Builder(
        builder: (context) {
          return _body(context);
        },
      ),
      backgroundColor: CustomColors.blue,
    );
  }

  Widget _body(BuildContext context) {
    return SafeArea(
        child: Container(
          width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          /*Background*/
          Container(
            height: MediaQuery.of(context).size.width,
            width: MediaQuery.of(context).size.height,
            color: CustomColors.white,
          ),
          /*Body Form*/
          Container(
            margin: EdgeInsets.only(top: 130),
            child: SingleChildScrollView(
              child: Column(
                children: [_items()],
              ),
            ),
          )
        ],
      ),
    ));
  }
  _items(){
    return FadeInDownBig(
    duration: Duration(milliseconds: 500),
    delay: Duration(milliseconds: 450),
    child: Container(
      color: CustomColors.white,
      child: Padding(
        padding: EdgeInsets.only(left: 0, right: 0, bottom: 0),
        child: FadeIn(
          duration: Duration(milliseconds: 500),
          delay: Duration(milliseconds: 900),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 0),
              delay: Duration(milliseconds: 0),
              childAnimationBuilder: (widget) =>SlideAnimation(
                verticalOffset: 0.0,
                child: FadeInAnimation(
                  child: widget,
                ),
              ),
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 20, right: 20),
                  child: Column(
                    children: [
                      SizedBox(height: 30,)
                    ],
                  ),
                ),
              ]
            )
          ),
        ),
      ),
    ),
    );
  }
}
