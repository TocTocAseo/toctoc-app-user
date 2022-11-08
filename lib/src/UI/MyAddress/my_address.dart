import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toc_toc/src/Models/data_address_VO.dart';
import 'package:toc_toc/src/Models/data_dates_create_order.dart';
import 'package:toc_toc/src/Providers/provider_bookings.dart';
import 'package:toc_toc/src/Providers/provider_create_order.dart';
import 'package:toc_toc/src/Providers/provider_home.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Services/services_address.dart';
import 'package:toc_toc/src/Services/services_create_order.dart';
import 'package:toc_toc/src/UI/Home/home.dart';
import 'package:toc_toc/src/UI/MyAddress/Widgets/widgets_my_address.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_default.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class MyAddressPage extends StatefulWidget {
  final bool can;
  MyAddressPage({Key? key, required this.can}) : super(key: key);
  MyAddress createState() => MyAddress();
}
class MyAddress extends State<MyAddressPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderMyAddress provider;
  late ProviderBookings providerBookings;
  final servicesAddress = new ServicesAddress();
  var limit = 10;
  RefreshController refreshController = RefreshController(initialRefresh: false);
  late ProviderHome providerHome;
  late ProviderCreateOrder providerCreateOrder;
  late ProviderMyAddress providerMyAddress;
  final servicesCreateOrder = ServicesCreateOrder();


  @override
  void initState() {
    provider = Provider.of<ProviderMyAddress>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.viewEmpty = false;
      provider.addressList = [];
      provider.addressSelect = null;
    });
    _address();
    super.initState();
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    providerCreateOrder = Provider.of<ProviderCreateOrder>(context);
    providerHome = Provider.of<ProviderHome>(context);
    provider = Provider.of<ProviderMyAddress>(this.context);
    providerBookings = Provider.of<ProviderBookings>(context);
    providerMyAddress = Provider.of<ProviderMyAddress>(context);
    return WillPopScope(
      onWillPop: backHandle.callToast,
      child: Scaffold(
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
        backgroundColor: CustomColors.blue,
      ),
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
            provider.viewEmpty?
            Center(
                child: containerEmpty(context, 'assets/images/ic_empty_notifications.png', Strings.my_address_empty, Strings.my_address_empty_msg)
            ):
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SmartRefresher(
                enablePullDown: true,
                enablePullUp: provider.addressList.length==(provider.page!+1)*limit?true:false,
                footer: ClassicFooter(
                  loadingText: 'Cargando...',
                  textStyle: TextStyle(fontFamily: Strings.font_book,fontSize: Dimens.fontSize17,color: CustomColors.blue),
                ),
                header: MaterialClassicHeader(
                  color: CustomColors.white,
                  backgroundColor: CustomColors.blue,
                ),
                physics: BouncingScrollPhysics(),
                controller: refreshController,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                child: SingleChildScrollView(child: provider.loadingView?
                Padding(padding: const EdgeInsets.only(top: 10), child: listLoading(this.context, 10, itemLoadingAddress(this.context)),)
                    :_listAddress(),),
              ),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*Footer option*/
            Align(alignment:Alignment.bottomCenter,child: _footer(),),
            /*App Bar*/
            Builder(builder: (context){
              if(widget.can){
                return appBarWithoutMenu(context, Strings.my_address);
              }else{
                return appBar(context, Strings.my_address, (){
                  _onRefresh();
                  openMenuDrawer();
                });
              }
            },)
          ],
        ),
      ),
    );
  }
  /*View menu drawer*/
  openMenuDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }


  _listAddress() {
    return Padding(
      padding: const EdgeInsets.only(left: 15,right: 15, top: 15, bottom: 60),
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.addressList.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (BuildContext context, int index){
            return AnimationConfiguration.staggeredList(
                position: index,
                delay: Duration(milliseconds: 250),
                duration: Duration(milliseconds: 700),
                child: SlideAnimation(
                  verticalOffset: 50.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemAddress(context,provider.addressList[index],_deleteAddress, _selectAddres)
                  ),
                )
            );
          },
        ),
      ),
    );
  }

_selectAddres(DataAddressInfoVO item) {
  provider.addressSelect = item;
  //__
  if(providerHome.serviceSelect?.type == "gang"){
    _createOrder();
  }else{
    if(widget.can){
      functions.openProfessionals(context);
    }else{
          (){};
    }
  }

}

  String typeService() {

    providerBookings.serviceTypeId =
        providerBookings.typesServiceSelect?.id ?? 0;

    switch (providerHome.serviceSelect?.type ?? "") {
      case "puntuales":
        return Strings.specific;
      case "general":
        return Strings.general;
      case "gang":
        return Strings.gang;
      default:
        return Strings.general;
    }
  }

  _createOrder() async {
    var machineId;
    var priceMachine;
    if (providerBookings.addMachine) {
      machineId = providerBookings.machines?[0].id;
      priceMachine = providerBookings.machines?[0].price;
    } else {
      machineId = 0;
      priceMachine = 0;
    }
    //Added list gifts
    List<GiftCreateOrder>? giftList = [];
    giftList = [];
    //Create list of dates
    List<DataDatesCreateOrder> dates = [];
    providerBookings.daysServiceDifferentHour.forEach((value) {
      DataDatesCreateOrder dat = DataDatesCreateOrder(
          date: value.date,
          totalperday:
          int.parse(providerBookings.typesServiceSelect?.price ?? "0"),
          startHour: providerBookings.startHourGang,
          endHour: 0,
          activities: [],
          areas: []);
      dates.add(dat);
    });
    var realTotal = double.parse(providerBookings.valueService?.costTotal ?? "0").toInt() +(priceMachine
    )- (providerCreateOrder.itemValidateCoupon?.discountValue ?? 0);

    int? request = await servicesCreateOrder.serviceCreateOrder(
        context,
        "",
        providerMyAddress.addressSelect!.id!,
        providerBookings.serviceTypeId,
        providerBookings.comments,
        machineId,
        dates,
        (providerCreateOrder.itemValidateCoupon?.id??0).toString(),
        realTotal.toInt(),
        providerBookings.tip,
        double.parse(providerBookings.valueService?.discount ?? "0").toInt(),
        providerCreateOrder.itemValidateCoupon?.discountValue ?? 0,
        providerBookings.countMeters,
        giftList,
        typeService());
    if (request != 0) {
      providerCreateOrder.createOrderId = request ?? 0;

      bool? addImage = await servicesCreateOrder.serviceAddImage(context, providerBookings.imageGang!, providerCreateOrder.createOrderId );
      if(addImage??false){

        //show alert Nos estaremos comunicando contigo
       // functions.openPayment(context);
        dialogDefault(context, "", Strings.weContact, Strings.accept, (){
          Navigator.of(context).pushReplacement(PageTransition(
              type: PageTransitionType.bottomToTop,
              curve: Curves.decelerate,
              duration: Duration(milliseconds: 500),
              child: HomePage()));
        });
      }else{
        functions.openSnackBarInfo(
            context, Strings.error_create_order, CustomColors.red, 'ic_sad.png');
      }

    } else {
      functions.openSnackBarInfo(
          context, Strings.error_create_order, CustomColors.red, 'ic_sad.png');
    }
  }


  _footer() {
    return Container(
      height: 70,
      padding: EdgeInsets.only(left: 50, right: 50, bottom: 5),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: CustomColors.gradientWhite
        ),
      ),
      child: Row(
        children: [
          Expanded(child: btnCustom(context, _addAddress, Strings.add_location, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 20, false)),
        ],
      ),
    );
  }

  /*Delete address*/
  _deleteAddress(DataAddressInfoVO item) {
    provider.addressSelect = item;
    functions.openDialogDeleteAddress(context,_cancelRemove,_confirmRemove);
  }

  /*Cancel delete item*/
  _cancelRemove() {
    Navigator.pop(context);
  }

  /*Confirm delete item*/
  _confirmRemove() async{
    Navigator.pop(context);
    await Future.delayed(Duration(milliseconds: 650));
    _deleteItemAddress();
  }

  /*View add address*/
  _addAddress() {
    functions.openAddAddress(context, widget.can);
  }

  _eventTimeOutAddress() {
    _address();
  }

  /*List address*/
  _address() {
    validators.connectionStatus(context, _eventAddress);
  }

  _eventAddress() async {
    var request = await (servicesAddress.address(this.context, limit, provider.page, _eventTimeOutAddress) );
    if(request!.items!=null){
      await Future.delayed(Duration(milliseconds: 500));
      for(var item in request.items!){provider.addAddress
      = item;}
      //provider.totalPage=request.totalPages;
      provider.loadingView = false;
      provider.viewEmpty = false;
    }else{
      if(provider.addressList.length!=0){
        provider.viewEmpty = false;
        provider.loadingView = false;
      }else{
        provider.viewEmpty = true;
        provider.loadingView = false;
        provider.addressList=[];
      }
    }
  }

  _eventCloseDialog() {}

  /*Delete Address*/
  _deleteItemAddress() {
    validators.connectionStatus(context, _eventDeleteAddress);
  }

  /*Event for delete address*/
  _eventDeleteAddress() async {
    var request = await servicesAddress.deleteAddress(context, provider.addressSelect!.id, _eventCloseDialog);
    if(request){
      Future.delayed(const Duration(milliseconds: 500),(){_updateView();});
    }
  }

  /*Load view*/
  _updateView() {
    provider.loadingView = true;
    provider.viewEmpty = false;
    provider.addressList = [];
    provider.addressSelect = null;
    _address();
  }

  /*Refresh list*/
  void _onRefresh() async {
    await Future.delayed(Duration(milliseconds: 1000));
    provider.viewEmpty = false;
    provider.loadingView = true;
    provider.page = 0;
    provider.addressList = [];
    _address();
    refreshController.refreshCompleted();
  }

  /*Refresh list loading*/
  void _onLoading() async{
    await Future.delayed(Duration(milliseconds: 1000));
    if(mounted)
      if(provider.addressList.length == (provider.page!+1)*limit){
        provider.page = provider.page! + 1;
        _address();
        refreshController.loadComplete();
      }
  }

}