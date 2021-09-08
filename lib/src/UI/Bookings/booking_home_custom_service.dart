import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/dialog_service_whatsapp.dart';
import 'package:toc_toc/src/UI/Bookings/Widgets/widgets_bookings.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/snack_bar_internet.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/utils.dart';

class BookingHomeCustomServicePage extends StatefulWidget {
  BookingHomeCustomService createState() => BookingHomeCustomService();
}
class BookingHomeCustomService extends State<BookingHomeCustomServicePage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ProviderBookings provider;
  ProviderHome providerHome;
  var _controllerCount = TextEditingController();
  var _countFocus = FocusNode();

  @override
  void initState() {
    provider = Provider.of<ProviderBookings>(this.context,listen: false);
    providerHome = Provider.of<ProviderHome>(this.context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.addOtherActivities = false;
      _initCustomService();
    });
    super.initState();
  }

  @override
  void dispose() {
    _controllerCount.dispose();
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
              margin: EdgeInsets.only(top: 130),
              child: SingleChildScrollView(child: Column(
                children: [
                  _items()
                ],
              ),),
            ),
            /*App Bar*/
            appBarWithoutMenuSubtitle(context,Strings.custom_your_service,utils.formatDate(provider.daysServiceDifferentHour[0].date.toString())),
          ],
        ),
      ),
    );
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
                childAnimationBuilder: (widget) => SlideAnimation(
                  verticalOffset: 0.0,
                  child: FadeInAnimation(
                    child: widget,
                  ),
                ),
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 20,right: 20),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        labelText(context,  providerHome.serviceSelect.name, Strings.font_semiBold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.blackText),
                        SizedBox(height: 5),
                        labelText(context,  Strings.protocol_clean, Strings.font_semiBold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.blackText),
                        labelText(context,  provider.typesServiceSelect.name, Strings.font_semiBold, Dimens.fontSize23, TextAlign.center, Alignment.center, CustomColors.blackText),
                        SizedBox(height: 10),
                        labelText(context,  '¡Podrás disfrutar un servicio premium e impecable! Durante este tiempo una de nuestras profesionales se encargará de la limpieza y desinfección de tu hogar de acuerdo a tus prioridades.', Strings.font_medium, Dimens.fontSize15, TextAlign.center, Alignment.center, CustomColors.blackText),
                        SizedBox(height: 25),
                        _listAreas(),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                  _sectionOtherActivities(),
                  Padding(
                    padding: EdgeInsets.only(left: 20,right: 20),
                    child: Column(
                      children: [
                        SizedBox(height: 15),
                        itemCheckSameDifferentRoutine(context, Strings.same_routine_clean, provider.checkSameRoutineService, _sameRoutine),
                        SizedBox(height: 5),
                        itemCheckSameDifferentRoutine(context, Strings.different_routine_clean, provider.checkDifferentRoutineService, _differentRoutine),
                        Divider(color: CustomColors.grayBorder,),
                        SizedBox(height: 15),
                        labelTextIcon(context, Strings.how_meters_your_home, 'assets/images/ic_meters.png', Strings.font_book, Dimens.fontSize16, TextAlign.start, Alignment.centerLeft, CustomColors.blackText),
                        SizedBox(height: 5),
                        textFieldBooking(context, textFieldCount(context)),
                        SizedBox(height: 25),
                        Container(
                          margin: EdgeInsets.only(left: 25,right: 25),
                          child: Row(
                            children: [
                              Expanded(child: btnCustom(context, _continueCreateService, Strings.continue_tour, CustomColors.blueDark, CustomColors.blueDark, CustomColors.white, Strings.font_semiBold, Dimens.fontSize17, TextAlign.center, 10, false)),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _sectionOtherActivities() {
    return Container(
      child: Column(
        children: [
          /*Header*/
          Container(
            padding: EdgeInsets.only(left: 30,right: 30,top: 15,bottom: 15),
            color: CustomColors.grayBorder,
            child: Row(
              children: [
                Expanded(child: labelText(context, Strings.add_other_activities, Strings.font_bold, Dimens.fontSize16, TextAlign.start, Alignment.centerLeft, CustomColors.black)),
                InkWell(
                  onTap: (){
                    provider.addOtherActivities=!provider.addOtherActivities;
                  },
                  child: Container(
                    child: Image(
                      height: 20,width: 40,
                      image: provider.addOtherActivities?AssetImage('assets/images/ic_activate.png'):AssetImage('assets/images/ic_deactivate.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20,),
          Visibility(
            visible: provider.addOtherActivities,
            child: Column(
              children: [
                _listOtherAreas(),
                SizedBox(height: 20,),
                Divider(color: CustomColors.grayBorder,)
              ],
            ),
          )
        ],
      ),
    );
  }

  _listAreas(){
    return Padding(
      padding: const EdgeInsets.only(left: 0,right: 0, top: 0),
      child: AnimationLimiter(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.65
          ),
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 4,
          itemBuilder: (BuildContext context, int index){
            return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 100),
                child: SlideAnimation(
                  verticalOffset: 10.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemArea(context,_openDetailArea)
                  ),
                )
            );
          },
        ),
      ),
    );
  }

  _listOtherAreas(){
    return Padding(
      padding: const EdgeInsets.only(left: 20,right: 20, top: 0),
      child: AnimationLimiter(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75
          ),
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 4,
          itemBuilder: (BuildContext context, int index){
            return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 100),
                child: SlideAnimation(
                  verticalOffset: 10.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemOtherArea(context,_openDetailArea)
                  ),
                )
            );
          },
        ),
      ),
    );
  }

  /*Init view*/
  _initCustomService() async{
    await Future.delayed(Duration(milliseconds: 200));
    dialogDefault(context,'', Strings.change_protocol_priori, Strings.accept, _closeDialogInit);
  }

  /*Widget text field meters house*/
  Widget textFieldCount (BuildContext context) {
    return TextFormField(
      controller: _controllerCount,
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(8),
        WhitelistingTextInputFormatter.digitsOnly,
      ],
      decoration: InputDecoration(
          contentPadding: EdgeInsets.all(10),
          fillColor: CustomColors.transparent,
          border: InputBorder.none,
          filled: true,
          hintText: '',
          hintStyle: TextStyle(
              fontFamily: Strings.font_book,
              fontSize: Dimens.fontSize17,
              color: CustomColors.blackText
          )
      ),
      style: TextStyle(
          fontFamily: Strings.font_book,
          fontSize: Dimens.fontSize17,
          color: CustomColors.blackText
      ),
      maxLines: 1,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.number,
      focusNode: _countFocus,
    );
  }

  /*Change state same routine*/
  _sameRoutine() {
    if(provider.checkDifferentRoutineService){
      provider.checkDifferentRoutineService=false;
    }
    provider.checkSameRoutineService=!provider.checkSameRoutineService;
  }

  /*Change state different routine*/
  _differentRoutine() {
    if(provider.checkSameRoutineService){
      provider.checkSameRoutineService=false;
    }
    provider.checkDifferentRoutineService=!provider.checkDifferentRoutineService;
    if(provider.checkDifferentRoutineService){
      dialogServiceWhatsapp(context, Strings.change_routine_whats, Strings.change_routine_whats_2+'+57 3186101212', Strings.continue_tour, _serviceWhatsApp);
    }
  }

  /*Continue creation service*/
  _continueCreateService() {
  }

  /*Close dialog init*/
  _closeDialogInit() {Navigator.pop(context);}

  /*Dialog Service WhatsApp*/
  _serviceWhatsApp() {
    Navigator.pop(context);
    FocusScope.of(context).requestFocus(new FocusNode());
  }

  /*View Detail Area*/
  _openDetailArea() {
    functions.openBookingDetailArea(context);
  }

}