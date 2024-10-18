
import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_areas_service_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class BookingDetailAreaPage extends StatefulWidget {
  BookingDetailArea createState() => BookingDetailArea();
}
class BookingDetailArea extends State<BookingDetailAreaPage>{

  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderBookings provider;
  ProviderHome? providerHome;

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context,listen: false);
    providerHome = Provider.of<ProviderHome>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      if(provider.primaryAreaSelect==null){
        provider.areaSelect = provider.secondaryAreaSelect;
      }else{
        provider.areaSelect = provider.primaryAreaSelect;
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    provider = Provider.of<ProviderBookings>(this.context);
    providerHome = Provider.of<ProviderHome>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      body: Builder(
        builder: (context){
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
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              color: CustomColors.white,
            ),
            /*Body form*/
            Container(
              child: Stack(
                children: [
                  _header(),
                  SingleChildScrollView(
                    child: Container(
                      margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*.32),
                      child: _bodyInfo(),
                    ),
                  )
                ],
              ),
            ),
            /*Bar internet*/
            Align(
              alignment: Alignment.bottomCenter,
              child: SnackBarInternet(),
            ),
            /*Back*/
            Align(
              alignment: Alignment.topLeft,
              child: InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Container(
                  margin: EdgeInsets.only(left: 5,top: 10),
                  child: FadeIn(
                    duration: Duration(milliseconds: 600),
                    delay: Duration(milliseconds: 150),
                    child: Image(
                      height: 40, width: 40,
                      color: CustomColors.blueDark,
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/ic_back.png'),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  _header() {
    return Container(
      height: MediaQuery.of(context).size.height*.35,
      width: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        color: CustomColors.grayBorder
      ),
      child: Stack(
        children: [
          Center(
            child: Image(
              image: AssetImage('assets/images/img_logo_toctoc.png'),
              fit: BoxFit.contain,
              height: 100,
              width: 100,
            ),
          ),
          FadeIn(
            duration: Duration(milliseconds: 700),
            delay: Duration(milliseconds: 400),
            child: Container(
              child: FadeInImage.assetNetwork(
                fit: BoxFit.cover,
                placeholder: '',
                image: provider.areaSelect?.photoUrl??'',
                height: MediaQuery.of(context).size.height*.35,
                width: MediaQuery.of(context).size.height,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _bodyInfo() {
    return Container(
      padding: EdgeInsets.only(top: 25, bottom: 25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(22), topRight: Radius.circular(22)),
        color: CustomColors.white
      ),
      child: Column(
        children: [
          /*Name area*/
          Container(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ZoomIn(
                  duration: Duration(milliseconds: 700),
                  delay: Duration(milliseconds: 400),
                  child: FadeInImage.assetNetwork(
                    fit: BoxFit.cover,
                    placeholder: 'assets/images/ic_house.png',
                    image: provider.areaSelect?.icon??'',
                    height: 40, width: 40,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: FadeInRightBig(
                    duration: Duration(milliseconds: 500),
                    delay: Duration(milliseconds: 450),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       Text(
                            provider.areaSelect?.name??'',
                            textAlign: TextAlign.start,
                            maxLines: 2,
                            style: TextStyle(
                                fontFamily: Strings.font_semiBold,
                                fontSize: Dimens.fontSize23,
                                color: CustomColors.blue
                            ),
                          ),
                        Text(
                            Strings.service+(provider.typesServiceSelect?.serviceType?.name??''),
                            textAlign: TextAlign.start,
                            maxLines: 2,
                            style: TextStyle(
                                fontFamily: Strings.font_semiBold,
                                fontSize: Dimens.fontSize13,
                                color: CustomColors.grayText
                            ),
                          ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 20),
          /*Information*/
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  color: CustomColors.grayLightBackground
              ),
              child: Text(
                Strings.information,
                textAlign: TextAlign.start,
                maxLines: 1,
                style: TextStyle(
                    fontFamily: Strings.font_semiBold,
                    fontSize: Dimens.fontSize17,
                    color: CustomColors.black
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
         Scrollbar(child: _listItemInformation(provider.areaSelect))
        ],
      ),
    );
  }

  _listItemInformation(Area? area){
    return AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: area!.areaSections?.length??0,
          scrollDirection: Axis.vertical,
          itemBuilder: (BuildContext context, int index){
            return AnimationConfiguration.staggeredList(
                position: index,
                delay: Duration(milliseconds: 100),
                duration: Duration(milliseconds: 100),
                child: SlideAnimation(
                  verticalOffset: 10.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                        child: itemInformationDetailArea(context, area.areaSections![index]),
                  ),
                )
            );
          },
        ),
    );
  }

}