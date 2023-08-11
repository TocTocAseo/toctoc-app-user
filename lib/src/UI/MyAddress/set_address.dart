import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:location_geocoder/location_geocoder.dart';

import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Providers/provider_my_address.dart';
import 'package:toc_toc/src/Services/services_address.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';
import 'package:diacritic/diacritic.dart';
import 'package:location/location.dart';
import 'package:location/location.dart' as loc;



class SetAddressPage extends StatefulWidget {
  final bool can;
  SetAddressPage({Key? key, required this.can}) : super(key: key);
  SetAddress createState() => SetAddress();
}

class SetAddress extends State<SetAddressPage>
    with SingleTickerProviderStateMixin {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  String? tempCity = "";
  late ProviderMyAddress provider;
  final servicesAddress = new ServicesAddress();
  AnimationController? _controllerAnimation;
  late GoogleMapController mapController;

  CameraPosition _initialPosition = CameraPosition(
    target: LatLng(0.0, -0.0),
    zoom: 1,
  );

  @override
  void initState() {
  // getPermissionGps();
    _controllerAnimation = AnimationController(
        vsync: this, duration: Duration(milliseconds: 1500));
    _controllerAnimation!.value = 0;
   // provider = Provider.of<ProviderMyAddress>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingMarker = false;
      provider.viewEmpty = false;
      provider.enableGeoCode = false;
      provider.viewMarker = false;

    });
    _initAnimation();
    super.initState();
  }

  @override
  void dispose() {
    _controllerAnimation!.dispose();
    mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderMyAddress>(this.context);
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
          builder: (context) {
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
            Stack(
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    child:_map(context)
                  ),
                ),
                Visibility(
                  visible: provider.viewMarker,
                  child: Center(
                    child: Container(
                      child: Lottie.asset(
                        'assets/anim/anim_marker.json',
                        width: 65,
                        height: 65,
                        controller: _controllerAnimation,
                        fit: BoxFit.contain,
                        repeat: true,
                        onLoaded: (composition) {
                          _controllerAnimation!
                            ..duration = composition.duration;
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            /*Footer option*/
            Align(
              alignment: Alignment.bottomCenter,
              child: _footer(),
            ),
            /*App Bar*/
            appBarSetAddress(context, provider.address, provider.loadingMarker)
          ],
        ),
      ),
    );
  }

  _footer() {
    return FadeInUp(
      duration: Duration(milliseconds: 450),
      delay: Duration(milliseconds: 500),
      child: Container(
        height: 70,
        padding: EdgeInsets.only(left: 50, right: 50, bottom: 10),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(color: CustomColors.transparent),
        child: Row(
          children: [
            Expanded(
                child: btnCustom(
                    context,
                    _addAddress,
                    Strings.continue_tour,
                    CustomColors.blue,
                    CustomColors.blue,
                    CustomColors.white,
                    Strings.font_semiBold,
                    Dimens.fontSize19,
                    TextAlign.center,
                    20,
                    provider.loadingBtn)),
          ],
        ),
      ),
    );
  }

  Widget _map(BuildContext context) {
    return GoogleMap(
      mapType: MapType.normal,
      onCameraMove: (CameraPosition cameraPos) {
        provider.latAddress = cameraPos.target.latitude;
        provider.lonAddress = cameraPos.target.longitude;
      },
      onCameraIdle: () {
        _geocodeFromCorToAddress();
        provider.enableGeoCode = true;
      },
      initialCameraPosition: _initialPosition,
      onMapCreated: (controller) {
        mapController = controller;
        _geocodeFromAddressToCor();
      },
    );
  }



 /*void _geocodeFromAddressToCor() async {
   provider.loadingMarker = false;
   final query = provider.address ?? "";

    var addresses = await GeocodingPlatform.instance.locationFromAddress(query);
    var result = addresses.first;

    provider.latAddress = result.latitude;
    provider.lonAddress = result.longitude;


    mapController.animateCamera(CameraUpdate.newLatLngZoom(
        LatLng(provider.latAddress, provider.lonAddress), 16.0));
    Future.delayed(const Duration(milliseconds: 1500), () {
      provider.viewMarker = true;
    });

 }*/


  void _geocodeFromAddressToCor() async {
    provider.loadingMarker = false;
    final query = provider.address ?? "";


    const _apiKey = 'AIzaSyCZAJiqtP7aW_kCOMVETr60HCNqslAlKWw';//'AIzaSyAXEizCrxWc2q58sICNByeVt1mQRq7LFRk';//'';//'';
    final LocatitonGeocoder geocoder = LocatitonGeocoder(_apiKey);
    final address = await geocoder.findAddressesFromQuery(query);
    print(address.first.coordinates);

    provider.latAddress = address.first.coordinates.latitude ?? 0.0;
    provider.lonAddress = address.first.coordinates.longitude ?? 0.0;

    mapController.animateCamera(CameraUpdate.newLatLngZoom(
        LatLng(provider.latAddress, provider.lonAddress), 16.0));
    Future.delayed(const Duration(milliseconds: 1500), () {
      provider.viewMarker = true;
    });


  }

  /*Geocode the address to coordinates*/


  /*Geocode the coordinates to address*/
  void _geocodeFromCorToAddress() async {
    if (provider.enableGeoCode) {
      provider.loadingMarker = true;
      String? locationAddress = '';
      var addresses = await GeocodingPlatform.instance
          .placemarkFromCoordinates(provider.latAddress, provider.lonAddress);
      var result = addresses.first;
      tempCity = result.administrativeArea;
      locationAddress = result.street;
      var locality = result.locality;
      /*var pos = locationAddress!.indexOf(',');
      locationAddress =
          locationAddress.substring(0, pos) + ',' + result.locality!;*/
      Future.delayed(const Duration(milliseconds: 1000), () {
        provider.address = locationAddress;
        provider.loadingMarker = false;
        compareCountry();
      });
    }
  }

  /*Init Animation*/
  _initAnimation() {
    _controllerAnimation!.duration = Duration(milliseconds: 1500);
    _controllerAnimation!.repeat();
  }

  _eventCloseDialog() {
    provider.loadingBtn = false;
  }

  /*Add Address*/
  _addAddress() {
    if (!provider.loadingBtn) {
      validators.connectionStatus(context, _eventAddAddress);
    }
  }

  compareCountry() async {
    String? temp = removeDiacritics(tempCity ?? "");
    String citySelect = removeDiacritics(provider.citySelect?.name ?? "");
    /*
     if (temp == citySelect ||
        (citySelect.contains("DC") && temp == "DC") ||
        (citySelect.contains("Bogota") &&
            temp == "Bogota"))
     */
   // if(citySelect.contains("Bogota")) {
      var request = await servicesAddress.addAddress(
          context,
          provider.newAddress!,
          provider.latAddress.toString(),
          provider.lonAddress.toString(),
          _eventCloseDialog);
      if (request) {
        provider.loadingBtn = false;
        Future.delayed(const Duration(milliseconds: 500), () {
          functions.openMyAddress(singleton.contextGlobal!, widget.can);
        });
      } else {
        provider.loadingBtn = false;
      }
    }/* else {
      provider.loadingBtn = false;
      functions.openDialogDifferentCity(context, _cancelRemove, _confirmRemove);
    }*/
 //}

  /*Cancel delete item*/
  _cancelRemove() {
    Navigator.pop(context);
  }

  /*Confirm delete item*/
  _confirmRemove() async {
    Navigator.pop(context);
    await Future.delayed(Duration(milliseconds: 650));
    functions.openAddAddress(context, widget.can);
  }

  /*Event for add address*/
  _eventAddAddress() async {
    provider.loadingBtn = true;
    _geocodeFromCorToAddress();
  }

  getPermissionGps() async {
    loc.Location location = new loc.Location();
    bool _serviceEnabled;
    PermissionStatus _permissionGranted;
    LocationData _locationData;
    _serviceEnabled = await location.serviceEnabled();

    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        return;
      }
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        loc.LocationData locationData;
        locationData = await location.getLocation();
        //getLocation(locationData);
        return;
      }
    }

  }
}
