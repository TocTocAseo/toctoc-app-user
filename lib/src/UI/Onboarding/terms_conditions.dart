import 'package:advance_pdf_viewer/advance_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/strings.dart';


class TermsConditions extends StatefulWidget {

  @override
  _TermsConditionsState createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  bool _isLoading = true;
  PDFDocument? doc;


  @override
  void initState() {
    super.initState();
    loadDocument();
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
      backgroundColor: CustomColors.blue,
    );
  }

  Widget _body(BuildContext context){
    return SafeArea(child: Container(
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          Container(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : PDFViewer(
              document: doc!
            ),
          ),
          appBarWithoutMenuWithoutCurve(context, "Términos y condiciones")
        ],
      ),
    ));
  }
  loadDocument() async {
     doc = await PDFDocument.fromAsset('assets/pdf/terms_conditions_2021.pdf');
    setState(() => _isLoading = false);
  }
}
