import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_user_VO.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_create_order.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Utils/api_constants.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentPage extends StatefulWidget {
  @override
  _PaymentPageState createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderCreateOrder providerCreateOrder;
  late ProviderBookings providerBookings;
  late ProviderMyAddress providerMyAddress;
  var dataUser = DataUserVO();
  Singleton singleton = Singleton();
  final Completer<WebViewController> _controller =
  Completer<WebViewController>();
  @override

  void initState() {
    var decodeJSON = jsonDecode(prefs.dataUser);
    dataUser = DataUserVO.fromJson(decodeJSON);
    providerCreateOrder =
        Provider.of<ProviderCreateOrder>(this.context, listen: false);
    providerBookings =
        Provider.of<ProviderBookings>(this.context, listen: false);
    providerMyAddress =
        Provider.of<ProviderMyAddress>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {});

    if (Platform.isAndroid) WebView.platform = SurfaceAndroidWebView(); // <<== THIS

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    providerCreateOrder = Provider.of<ProviderCreateOrder>(this.context);
    providerBookings = Provider.of<ProviderBookings>(this.context);
    providerMyAddress = Provider.of<ProviderMyAddress>(this.context);
    return Scaffold(
      key: _scaffoldKey,
      resizeToAvoidBottomInset: true,
      body: Builder(
        builder: (context) {
          return _body(context);
        },
      ),
      backgroundColor: CustomColors.blue,
    );
  }

  Widget _body(BuildContext context) {
    //Data to form epayco link
    var tempMachine =0;
    if(providerBookings.addMachine){
     tempMachine = providerBookings.machines?[0].price??0;
    }
    var tempName = dataUser.user!.fullname!.replaceAll(" ", "");
    var total = double.parse(providerBookings.valueService?.costTotal ?? "0").toInt() +(providerBookings.tip)+(tempMachine
    )- (providerCreateOrder.itemValidateCoupon?.discountValue ?? 0);
    var direction = (providerMyAddress.addressSelect?.typeStreet ?? "") +
        (providerMyAddress.addressSelect?.street ?? "0") +
        (providerMyAddress.addressSelect?.streetNumber ?? "0") +
        (providerMyAddress.addressSelect?.interior ?? "");
    //Url epayco
    var url = ApiConstants.urlPayment +
        providerCreateOrder.createOrderId.toString() +
        "/" +
        total.toString() +
        "/" +
        tempName+"/"+direction;
    print("la url de pago es $url");
    return SafeArea(
        child: Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      color: CustomColors.white,
      child:
            WebView(
              initialUrl: Uri.encodeFull(url),
              javascriptMode: JavascriptMode.unrestricted,
              onWebViewCreated: (WebViewController webViewController) {
                _controller.complete(webViewController);
              },
              navigationDelegate: (NavigationRequest request) {
                print(request.url);
                //El contains es temporal
                if (request.url == Strings.responce_epayco
                   || request.url.contains("https://msecure.epayco.co/response/")
                    ) {
                 singleton.idItemMenu=1;
                  Navigator.pushReplacement(context,
                      functions.openDialogPayment(context));
                }else if(request.url.contains("http://secure2.payco.co/callback_app?ref_payco=")){
                  Navigator.pop(context);
                }
                return NavigationDecision.navigate;
              },
            )
    ));
  }
}
