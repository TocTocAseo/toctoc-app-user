import 'package:flutter/material.dart';
import 'package:toc_toc/src/UI/Home/home.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class CallBackPayments extends StatefulWidget {
  const CallBackPayments({Key? key}) : super(key: key);

  @override
  _CallBackPaymentsState createState() => _CallBackPaymentsState();
}

class _CallBackPaymentsState extends State<CallBackPayments> {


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
                  "¡Pago exitoso!",
                  style: TextStyle(
                    fontSize: 30,
                    color: CustomColors.blueDark,
                    fontFamily: Strings.font_bold
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  "No olvides, estar pendiente del estado de tu servicio el día solicitado.",
                  style: TextStyle(
                      fontSize: 18,
                      color: CustomColors.blueDark,
                      fontFamily: Strings.font_light,
                      fontWeight: FontWeight.normal
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  "En los próximos días recibirás tu factura electrónica",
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
        )
      ],
    );
  }
}
