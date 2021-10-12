import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_swiper_null_safety/flutter_swiper_null_safety.dart';

import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class TourPage extends StatefulWidget {
  Tour createState() => Tour();
}

class Tour extends State<TourPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  List<String> titlesTour = [Strings.title_tour_1, Strings.title_tour_2, Strings.title_tour_3];
  List<String> textTour = [Strings.message_tour_1, Strings.message_tour_2, Strings.message_tour_3];
  List<String> imagesTour = ['assets/images/img_tour_one.jpg','assets/images/img_tour_two.jpg','assets/images/img_tour_three.jpg'];
  //SwiperController controllerSlider;
  int position = 0;

  @override
  void initState() {
    //controllerSlider = SwiperController();
    super.initState();
  }

  @override
  void dispose() {
    //controllerSlider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: Builder(
        builder: (context){
          return _body(context);
        },
      ),
      backgroundColor: CustomColors.shadowGray,
    );
  }

  Widget _body(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: CustomColors.shadowGray,
      ),
      child: Stack(
        children: [

          /*Item tour*/
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: new Swiper(
                fade: 0.8,
                scale: 1,
                itemBuilder: (BuildContext context, int index){
                  return itemTour(context, imagesTour[index], titlesTour[index], textTour[index], position, _skipTour);
                },
                onIndexChanged: (index){
                  setState(() {
                    position = index;
                  });
                },
                itemCount: 3,
                physics: BouncingScrollPhysics(),
                control: new SwiperControl(),

              )
              /*child: Swiper(

                duration: 500,
                loop: false,
                autoplay: true,

                scrollDirection: Axis.vertical,
                pagination: new SwiperPagination(alignment: Alignment.centerRight),

              ),*/
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(bottom:90),
              child: AnimatedSmoothIndicator(
                activeIndex: position,
                count:  3,
                effect:  JumpingDotEffect(
                  activeDotColor: CustomColors.blue,
                  dotColor: CustomColors.white.withOpacity(.2),
                  //elevation: 10,
                  radius: 10,
                  dotHeight: 12,
                  dotWidth: 12
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*Skip tour*/
  _skipTour() {
    prefs.viewTour = '1';
    if(prefs.uidUser=='0'){
      functions.openSelectAccess(this.context);
    } else{
      //functions.openHome(this.context);
    }
  }
}
