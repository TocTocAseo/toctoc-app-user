import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/UI/Home/home.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/strings.dart';

import '../../Models/data_history_order.dart';
import '../../Providers/provider_create_order.dart';
import '../../Services/services_order.dart';
import '../../Utils/functions.dart';

class CallBackPayments extends StatefulWidget {
  final String orderId;
  const CallBackPayments({Key? key, required this.orderId}) : super(key: key);

  @override
  _CallBackPaymentsState createState() => _CallBackPaymentsState();
}

class _CallBackPaymentsState extends State<CallBackPayments> {

  final servicesOrder = ServicesOrder();
  String statusPayment = "";
  bool loading = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _eventGetStatusPayment();
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _body(context),
    );
  }

  Widget _body(BuildContext context){
    return Stack(
      children: [
        Image(
          image: AssetImage("assets/images/paymentsBG.png"),
          width: double.infinity,
          height: MediaQuery.of(context).size.height,
          fit: BoxFit.cover,
        ),
        Positioned(
          bottom: 30,
          left: 25,
          right: 25,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 25),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withOpacity(.5),
            ),
            child: Column(
              children: [
                //ss
                Image(
                  image: AssetImage("assets/images/icToctoc.png"),
                  width: 125,
                  height: 30,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 25),
                Text(
                  _getTitle(statusPayment),
                  style: TextStyle(
                    fontSize: 30,
                    color: CustomColors.blueDark,
                    fontFamily: Strings.font_bold
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  _getDescription(statusPayment),
                  style: TextStyle(
                      fontSize: 18,
                      color: CustomColors.blueDark,
                      fontFamily: Strings.font_light,
                      fontWeight: FontWeight.normal
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  "",
                  style: TextStyle(
                      fontSize: 17,
                      color: CustomColors.blueDark,
                      fontFamily: Strings.font_light,
                      fontWeight: FontWeight.normal
                  ),
                ),
                SizedBox(height: 25),
                btnCustom(context, (){
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => HomePage()),
                          (Route<dynamic> route) => false);
                }, "Ir al inicio", CustomColors.blueDark, CustomColors.blueDark, Colors.white, Strings.font_bold, 15, TextAlign.center, 30, false)
                //
              ],
            )
            ,
          ),
        ),
        Visibility(
          visible: loading,
          child: Positioned(
            bottom: 250,
            left: 100,
            right: 100,
            child: Center(child: SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(color: CustomColors.blue))),
          ),
        ),

      ],
    );
  }

  String _getTitle(String status){
    switch(status){
      case Strings.paid:
        return Strings.paidApproved;
      case Strings.pending:
        return Strings.paidPending;
      case Strings.rejected:
        return Strings.paidRejected;
      default:
        return "";
    }
  }

  String _getDescription(String status){
    switch(status){
      case Strings.paid:
        return Strings.descriptionPaidApproved;
      case Strings.pending:
        return Strings.descriptionPaidPending;
      case Strings.rejected:
        return Strings.descriptionPaidRejected;
      default:
        return "";
    }
  }

  _eventGetStatusPayment() async {
    setState(() {
      loading = true;
    });
    PaymentsStatusOrder? request = await servicesOrder.serviceGetOrderPaymentStatus(context,widget.orderId);
    if (request != null) {
      print(request.data?.paymentStatus??"");
      setState(() {
        loading = false;
        statusPayment = request.data?.paymentStatus??"";
      });
    } else {
      setState(() {
        loading = false;
      });
      functions.openSnackBarInfo(
          context, Strings.errorGetPaymentStatus, CustomColors.red, 'ic_sad.png');
    }
  }

}
