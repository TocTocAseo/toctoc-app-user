import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/image_picker_handler.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class DialogUploadPhoto extends StatelessWidget {
  ImagePickerHandler _listener;
  AnimationController? _controller;
  late BuildContext context;

  DialogUploadPhoto(this._listener, this._controller);

  Animation<double>? _drawerContentsOpacity;
  Animation<Offset>? _drawerDetailsPosition;

  bool statePermissionsPhotos = false;
  bool statePermissionsGallery = false;

  void initState() {
    _drawerContentsOpacity = new CurvedAnimation(
      parent: new ReverseAnimation(_controller!),
      curve: Curves.fastOutSlowIn,
    );
    _drawerDetailsPosition = new Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(new CurvedAnimation(
      parent: _controller!,
      curve: Curves.fastOutSlowIn,
    ));
  }
  getImage(BuildContext context) {
    if (_controller == null ||
        _drawerDetailsPosition == null ||
        _drawerContentsOpacity == null) {
      return;
    }
    _controller!.forward();
    showDialog(
      context: context,
      builder: (BuildContext context) => new SlideTransition(
        position: _drawerDetailsPosition!,
        child: new FadeTransition(
          opacity: new ReverseAnimation(_drawerContentsOpacity!),
          child: this,
        ),
      ),
    );
  }
  void dispose() {
    _controller!.dispose();
  }
  startTime() async {
    var _duration = new Duration(milliseconds: 200);
    return new Timer(_duration, navigationPage);
  }
  void navigationPage() {
    Navigator.pop(context);
  }
  dismissDialog() {
    _controller!.reverse();
    startTime();
  }
  /*Validate permission camera*/
  _validateCamera() async {
    final status = await Permission.camera.request();
    if(status==PermissionStatus.granted){statePermissionsPhotos=true;statePermissionsGallery=false;}
    validateStatusPermission(status);
  }

  /*Validate permission gallery*/
  _validateGallery() async {
    final status = await Permission.photos.request();
    if(status==PermissionStatus.granted){statePermissionsGallery=true;statePermissionsPhotos=false;}
    validateStatusPermission(status);
  }

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return new Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: (){},
          splashColor: CustomColors.transparent,
          highlightColor: CustomColors.transparent,
          child: new Opacity(
            opacity: 1.0,
            child: Container(
              margin: EdgeInsets.only(left: 40, right: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      /*Info*/
                      Container(
                        padding: EdgeInsets.only(top: 0, bottom: 10, left: 0, right: 0),
                        decoration: BoxDecoration(
                            color: CustomColors.white,
                            borderRadius: BorderRadius.all(Radius.circular(5)),
                            border: Border.all(color: CustomColors.blue, width: 3)
                        ),
                        child: Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.only(bottom: 10, top: 10),
                                decoration: BoxDecoration(
                                  color: CustomColors.blue,
                                ),
                                child: Center(
                                  child: Text(
                                    Strings.selection,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: Strings.font_book,
                                        fontSize: Dimens.fontSize17,
                                        color: CustomColors.white
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: (){_validateCamera();},
                                child: Container(
                                  padding: const EdgeInsets.only(top: 12,bottom: 12),
                                  width: MediaQuery.of(context).size.width,
                                  child: Text(
                                    Strings.camera,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: Strings.font_medium,
                                        fontSize: Dimens.fontSize17,
                                        color: CustomColors.blackText
                                    ),
                                  ),
                                ),
                              ),
                              Divider(height: 1, color: CustomColors.grayBorder),
                              InkWell(
                                onTap: (){_validateGallery();},
                                child: Container(
                                  padding: const EdgeInsets.only(top: 12,bottom: 12),
                                  width: MediaQuery.of(context).size.width,
                                  child: Text(
                                    Strings.gallery,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: Strings.font_medium,
                                        fontSize: Dimens.fontSize17,
                                        color: CustomColors.blackText
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 25),
                      /*Btn Accept*/
                      btnCustom(context, dismissDialog, Strings.cancel, CustomColors.blue, CustomColors.blue, CustomColors.white, Strings.font_semiBold, Dimens.fontSize19, TextAlign.center, 30, false)
                    ],
                  )
                ],
              ),
            ),
          ),
        ));
  }


  validateCamera() async {
    final status = await Permission.camera.request();
    validateStatusPermission(status);
  }
  validateGallery() async {
    final status = await Permission.photos.request();
    validateStatusPermission(status);
  }
  Widget _btnCustom(
      String nameBottom, Color? color, String icon, Function action) {
    return GestureDetector(
      child: Container(
        width: double.infinity,
        child: Row(
          children: [
            Image.asset(
              "Assets/images/$icon",
              width: 35,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              nameBottom,
              style: TextStyle(
                  fontFamily: Strings.font_bold,
                  fontSize: 15,
                  color: CustomColors.blackText),
            ),
          ],
        ),
      ),
      onTap: () {
        action();
      },
    );
  }
  validateStatusPermission(PermissionStatus status) async {
    switch (status) {
      case PermissionStatus.granted:
        if (statePermissionsPhotos) {
          _listener.openCamera();
        } else if (statePermissionsGallery) {
          _listener.openGallery();
        }
        break;
      case PermissionStatus.denied:
      //  bool aux = await showAlert(context, Strings.alertTextPhotos);
        if (true) {
          dismissDialog();
          statePermissionsPhotos = false;
        }
        break;
      case PermissionStatus.restricted:
      case PermissionStatus.permanentlyDenied:
      case PermissionStatus.limited:
      //bool aux = await showAlert(context, Strings.alertTextPhotos);
        if (true) {
          dismissDialog();
          openAppSettings();
        }
    }
  }

}