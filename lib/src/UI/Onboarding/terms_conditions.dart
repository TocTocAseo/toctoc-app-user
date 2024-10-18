import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
//import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class TermsConditions extends StatefulWidget {
  @override
  _TermsConditionsState createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  var pdf = '';

  Future<bool> prepare() async {
    if(await Permission.storage.request().isGranted) {
      var f = await fromAsset(Strings.path_conditions, 'terms.pdf');
      setState(() {
        pdf = f.path;
      });
      return true;
    }
    else{
      throw 'Error';
    }
  }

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
    return Container();/*SafeArea(
        child: Container(
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          Container(
            child: FutureBuilder<bool>(
                future: prepare(),
                builder: (context, snapshot) {
                  if(snapshot.hasData){
                    return PDFView(
                      filePath: pdf,
                      enableSwipe: true,
                      swipeHorizontal: true,
                      autoSpacing: false,
                      pageFling: false,
                      onError: (error) {
                        print(error.toString());
                      },
                      onPageError: (page, error) {
                        print('$page: ${error.toString()}');
                      },
                    );
                  }
                  else if(snapshot.hasError){
                    return const Center(child: Text("ERROR"),);
                  }
                  else{
                    return const Center(child: CircularProgressIndicator());
                  }
                }
            )
          ),
          appBarWithoutMenuWithoutCurve(context, "Términos y condiciones")
        ],
      ),
    ));*/
  }


  Future<File> fromAsset(String asset, String filename) async {
    // To open from assets, you can copy them to the app storage folder, and the access them "locally"
    Completer<File> completer = Completer();

    try {
      var dir = await getApplicationDocumentsDirectory();
      File file = File("${dir.path}/$filename");
      var data = await rootBundle.load(asset);
      var bytes = data.buffer.asUint8List();
      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }

    return completer.future;
  }
}
