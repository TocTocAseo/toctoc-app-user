import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_history_order.dart';
import 'package:toc_toc/src/Providers/provider_Orders.dart';
import 'package:toc_toc/src/UI/Order/widgets/widget_order.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';

class SubOrders extends StatefulWidget {
  @override
  _SubOrdersState createState() => _SubOrdersState();
}

class _SubOrdersState extends State<SubOrders> {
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
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*0.8,
                    child: ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: providerOrders.itemSelected!.suborders!.length,
                        itemBuilder: (BuildContext context, int index) {
                          return itemOldSubOrder(context,providerOrders.itemSelected?.suborders?[index], _selectSubOrder);
                        }
                    ),
                  )
                ],
              ),
            ),
            appBarWithoutMenuWithoutCurve(context, "Subordenes")
          ],
        ),
      ),
    );
  }

  _selectSubOrder(Suborder subOrder){
    providerOrders.subOrder = subOrder;
    functions.openDetailSubOrders(context);
  }
  /*View menu drawer*/
  openMenuDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }
}
