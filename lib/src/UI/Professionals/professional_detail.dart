import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_professionals.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Professionals/Widgets/widgets_professionals.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class ProfessionalDetailPage extends StatefulWidget {
  ProfessionalDetail createState() => ProfessionalDetail();
  /*Function(DataServiceProfessionalInfoVO) onSelectProfessional;
  ProfessionalDetailPage({required this.onSelectProfessional});*/
}



class ProfessionalDetail extends State<ProfessionalDetailPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderProfessionals provider;

  @override
  void initState() {
    provider = Provider.of<ProviderProfessionals>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingBtn = false;
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderProfessionals>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      drawer: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Colors.transparent,
          ),
          child: MenuDrawer()),
      body: Builder(
        builder: (context){
          return _body(context);
        },
      ),
      resizeToAvoidBottomInset: false,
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
            /*Background Blue Header*/
            Container(
              height: 160,
              width: MediaQuery.of(context).size.width,
              color: CustomColors.blue,
            ),
            /*Body form*/
            Container(
              margin: EdgeInsets.only(top: 140),
              decoration: BoxDecoration(
                color: CustomColors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
              ),
              child: SingleChildScrollView(
                child: _items(),
              ),
            ),
            /*Header*/
            headerProfessionalDetail(context,Strings.professional_toc_toc,provider.professionalSelect!.photoUrl!),
          ],
        ),
      ),
    );
  }

  _items(){
    return Padding(
      padding: EdgeInsets.only(left: 25, right: 25, top: 0),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: FadeIn(
              duration: Duration(milliseconds: 600),
              delay: Duration(milliseconds: 550),
              child: Container(
                height: 150,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: CustomColors.transparent,
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/images/img_bubbles_professional.png')
                    )
                ),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 100),
              delay: Duration(milliseconds: 50),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 0.0,
                child: FadeInAnimation(
                  child: widget,
                ),
              ),
              children: [
                SizedBox(height: 70),
                labelText(context, provider.professionalSelect?.fullname??"Maria Rojas", Strings.font_bold, Dimens.fontSize19, TextAlign.center, Alignment.topCenter, CustomColors.blackText),
                SizedBox(height: 5),
                labelText(context, provider.professionalSelect?.occupation??"Empleada", Strings.font_book, Dimens.fontSize17, TextAlign.center, Alignment.topCenter, CustomColors.blackText),
                SizedBox(height: 5),
                Container(height: 1,width: 150,color: CustomColors.grayBorder,),
                SizedBox(height: 5),
                Container(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(image: AssetImage('assets/images/ic_star_select.png'),fit: BoxFit.cover,height: 17,width: 17,),
                      SizedBox(width: 5),
                      labelText(context, provider.professionalSelect!.rate.toString(), Strings.font_book, Dimens.fontSize17, TextAlign.center, Alignment.topCenter, CustomColors.blackText),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                /*Skills*/
                Container(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image(image: AssetImage('assets/images/ic_skills.png'),fit: BoxFit.cover,height: 40,width: 40,),
                      SizedBox(width: 1),
                      labelText(context, Strings.my_abilities, Strings.font_semiBold, Dimens.fontSize17, TextAlign.start, Alignment.centerLeft, CustomColors.blackText),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    border: Border.all(color: CustomColors.grayBorder, width: 1),
                    color: CustomColors.grayBackground.withOpacity(.5)
                  ),
                  child: labelText(context,provider.professionalSelect?.skill??"Organizada y Responsable", Strings.font_book, Dimens.fontSize15, TextAlign.justify, Alignment.center, CustomColors.blackText),
                ),
                SizedBox(height: 30),
                FadeInUpBig(duration:Duration(milliseconds: 500),delay:Duration(milliseconds: 620),child: btnCustom(context, _onSelectProfessional, Strings.select, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize17, TextAlign.center, 50, false)),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
/*Select professional*/
  _onSelectProfessional(){
    functions.openProfessionals(context);
  }
}