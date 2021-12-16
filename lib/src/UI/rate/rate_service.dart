import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_Orders.dart';
import 'package:toc_toc/src/Services/services_rating.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_rating.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';
class RateService extends StatefulWidget {

  @override
  _RateService createState() => _RateService();
}

class _RateService extends State<RateService> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOrders providerOrders;
  bool isLoading = false;
  ServicesRating servicesRating = ServicesRating();
  String rateService ="0";
  String rateProfessional ="0";
  Singleton singleton = Singleton();
  @override
  void initState() {
    providerOrders = Provider.of<ProviderOrders>(this.context, listen: false);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    providerOrders = Provider.of<ProviderOrders>(this.context);
    singleton.contextGlobal = context;
    return Scaffold(
      key: _scaffoldKey,
      drawer: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Colors.transparent,
          ),
          child: MenuDrawer()),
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
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              color: CustomColors.white,
            ),
            Container(
              margin: EdgeInsets.only(top: 80),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                  child: Column(
                    children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.all(
                              Radius.circular(10)),
                          child: FadeInImage.memoryNetwork(
                            fit: BoxFit.fill,
                            placeholder: kTransparentImage,
                            image: providerOrders.itemSelected!
                                .professional?.photoUrl ??
                                'assets/images/img_logo_toctoc.png',
                            height: 100,
                            width: 100,
                          ),
                        ),
                      ],
                    ),
                      SizedBox(height: 20,),
                      /*Information*/
                      Text(
                          providerOrders.itemSelected!
                              .professional?.fullname ??
                              "",
                          style: TextStyle(
                              fontFamily: Strings.font_semiBold,
                              fontSize: Dimens.fontSize19,
                              color: CustomColors.black)),
                      SizedBox(height: 5),
                      Text(
                        "Profesional de limpieza",
                        style: TextStyle(
                            fontFamily: Strings.font_book,
                            fontSize: Dimens.fontSize15,
                            color: CustomColors.black),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                              color:
                              CustomColors.white,
                              border: Border.all(
                                  color: CustomColors.gray.withOpacity(0.5), width: 1),
                              borderRadius:
                              BorderRadius.all(Radius.circular(5))),
                          child:Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(Strings.rating_professional,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: Strings.font_semiBold,
                                    fontSize: Dimens.fontSize15,
                                    color: CustomColors.black),),
                                SizedBox(height: 5),
                                Text(Strings.rating_one_to_five,
                                  style: TextStyle(
                                      fontFamily: Strings.font_bold,
                                      fontSize: Dimens.fontSize15,
                                      color: CustomColors.black),),
                                SizedBox(height: 5),
                                RatingBar.builder(
                                  itemSize: 40,
                                  initialRating: 1,
                                  minRating: 1,
                                  direction: Axis.horizontal,
                                  itemCount: 5,
                                  itemBuilder: (context, _) => Icon(
                                    Icons.star,
                                    color: CustomColors.yellow,
                                  ),
                                  onRatingUpdate: (ratingProfessional) {
                                    rateProfessional = ratingProfessional.toString();
                                    print(ratingProfessional);
                                  },
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                              color:
                              CustomColors.white,
                              border: Border.all(
                                  color: CustomColors.gray.withOpacity(0.5), width: 1),
                              borderRadius:
                              BorderRadius.all(Radius.circular(5))),
                          child:Padding(
                            padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 15, bottom: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(Strings.rating_service,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: Strings.font_semiBold,
                                      fontSize: Dimens.fontSize15,
                                      color: CustomColors.black),),
                                SizedBox(height: 5),
                                Text(Strings.rating_one_to_ten,
                                  style: TextStyle(
                                      fontFamily: Strings.font_bold,
                                      fontSize: Dimens.fontSize15,
                                      color: CustomColors.black),),
                                SizedBox(height: 5),
                                RatingBar.builder(
                                  itemSize: 27,
                                  initialRating: 1,
                                  minRating: 1,
                                  direction: Axis.horizontal,
                                  itemCount: 10,
                                  itemBuilder: (context, _) => Icon(
                                    Icons.star,
                                    color: CustomColors.yellow,
                                  ),
                                  onRatingUpdate: (ratingServices) {
                                    rateService = ratingServices.toString();
                                    print(ratingServices);
                                  },
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20
                      ),
                      btnCustom(context, _rateServices, "Enviar", CustomColors.blue, CustomColors.blue, CustomColors.white,
                          Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 40, isLoading)
                  ],
                  ))
              ),
            ),
            appBarWithoutMenuWithoutCurve(context, "Calificación")
          ],
        ),
      ),
    );
  }
 _rateServices ()async{
    isLoading = true;
    bool? rating = await servicesRating.serviceRateSubOrder(context, rateService, (providerOrders.subOrder?.id??0).toString());
    if(rating??false){
      bool? ratingProfessional = await servicesRating.serviceRateProfessional(context, rateProfessional, (providerOrders.itemSelected?.professional?.id??0).toString());
      if(ratingProfessional??false){
        isLoading = false;
        singleton.idItemMenu=1;
        dialogRating(context, Strings.congratulations,
            Strings.dialog_rating, Strings.continue_tour, _functionDialogHome);
      }else{
        isLoading = false;
        functions.openSnackBarInfo(
            context, "No se ha podido calificar el servicio", CustomColors.red, 'ic_sad.png');
      }
    }else{
      isLoading = false;
      functions.openSnackBarInfo(
          context, "No se ha podido calificar el servicio", CustomColors.red, 'ic_sad.png');
    }
 }
  /*Function dialog select days*/
  _functionDialogHome() {
    functions.openHome(context);
  }
}
