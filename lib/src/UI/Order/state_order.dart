import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_Orders.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
class StateOrder extends StatefulWidget {

  @override
  _StateOrderState createState() => _StateOrderState();
}

class _StateOrderState extends State<StateOrder> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderOrders providerOrders;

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
      body: Builder(
        builder: (context) {
          return _body(context);
        },
      ),
      backgroundColor: CustomColors.blue,
    );
  }
  Widget _body (BuildContext context){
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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child:
                Column(
                  children: [
                    Container(
                      child: Column(
                        children: [
                          SizedBox(height: 20),
                          //Date
                          Text(providerOrders.subOrder?.date??"",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  fontFamily: Strings.font_semiBold,
                                  fontSize: Dimens.fontSize23,
                                  color: CustomColors.blackText)
                          ),
                          SizedBox(height: 30),
                          (providerOrders.subOrder?.suborderStatus?.id??0) !=5?
                          //Info, if the professional hasn´t finished
                         Column(
                           children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.start,
                               children: [
                                 SizedBox(width: 5),
                                 Image(
                                   width: 30,
                                   height: 30,
                                   image: AssetImage('assets/images/ic_black_circle.png'),
                                 ),
                                 SizedBox(width: 5),
                                 Text(providerOrders.subOrder?.suborderStatus?.name??"",
                                     style: TextStyle(
                                         fontFamily: Strings.font_book,
                                         fontSize: Dimens.fontSize19,
                                         color: CustomColors.blue)
                                 ),
                               ],
                             ),
                             SizedBox(height: 20),
                             Row(
                               mainAxisAlignment: MainAxisAlignment.start,
                               children: [
                                 SizedBox(width: 15),
                                 Container(
                                   width: 10,
                                   height: 10,
                                   decoration:
                                   BoxDecoration(shape: BoxShape.circle, color: CustomColors.ligthGray),
                                 ),
                                 SizedBox(width: 15),
                                 Text(Strings.status,
                                     style: TextStyle(
                                         fontFamily: Strings.font_book,
                                         fontSize: Dimens.fontSize19,
                                         color: CustomColors.ligthGray)
                                 ),
                               ],
                             ),
                             SizedBox(height: 50),
                             btnCustom(context, (){},
                                 "Calificar servicio",
                                 CustomColors.ligthGray,CustomColors.ligthGray,
                                 CustomColors.white,Strings.font_semiBold,
                                 Dimens.fontSize19,TextAlign.center,40,false)
                           ],
                         ):
                          //if professional has finished
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(width: 5),
                                  Image(
                                    width: 30,
                                    height: 30,
                                    image: AssetImage('assets/images/ic_black_circle.png'),
                                  ),
                                  SizedBox(width: 5),
                                  Text(providerOrders.subOrder?.suborderStatus?.name??"",
                                      style: TextStyle(
                                          fontFamily: Strings.font_book,
                                          fontSize: Dimens.fontSize19,
                                          color: CustomColors.blue)
                                  ),
                                ],
                              ),
                              //Vertical line
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(width: 13),
                                  Container(
                                    height: MediaQuery.of(context).size.height*0.1,
                                    child: VerticalDivider(
                                      color: CustomColors.gray,
                                      width: 3,
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: 50),
                              btnCustom(context, functions.openRatingService(context),
                                  "Calificar servicio",
                                  CustomColors.blue,CustomColors.blue,
                                  CustomColors.white,Strings.font_semiBold,
                                  Dimens.fontSize19,TextAlign.center,40,false)
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            appBarWithoutMenuWithoutCurve(context, "Estados")
          ],
        ),
      ),
    );
  }
}
