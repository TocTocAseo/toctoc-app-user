import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_image_picker.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class ImagePickerHandler {
  late DialogUploadPhoto imagePicker;
  AnimationController? _controller;
  ImagePickerListener _listener;

  ImagePickerHandler(this._listener, this._controller);

  /*Event for open camera*/
  openCamera() async {
    imagePicker.dismissDialog();
    var image = await (ImagePicker().pickImage(source: ImageSource.camera) as FutureOr<XFile>);
    cropImage(image);
  }

  /*Event for open gallery*/
  openGallery() async {
    imagePicker.dismissDialog();
    var image = await (ImagePicker().pickImage(source: ImageSource.gallery) as FutureOr<XFile>);
    cropImage(image);
  }

  /*Initialize image picker*/
  void initialize() {
    imagePicker = new DialogUploadPhoto(this, _controller);
    imagePicker.initState();
  }

  /*Fix image*/
  Future cropImage(XFile image) async {
    File? croppedFile = await ImageCropper.cropImage(
      sourcePath: image.path,
      aspectRatioPresets: [
        CropAspectRatioPreset.square,
        CropAspectRatioPreset.ratio3x2,
        CropAspectRatioPreset.original,
        CropAspectRatioPreset.ratio4x3,
        CropAspectRatioPreset.ratio16x9
      ],
      iosUiSettings: IOSUiSettings(
        title: Strings.edit_photo,
      ),
      androidUiSettings: AndroidUiSettings(
          toolbarTitle: Strings.edit_photo,
          toolbarColor: CustomColors.white,
          toolbarWidgetColor: CustomColors.blackText,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: true),
      /* aspectRatio: CropAspectRatio(
          ratioX: 1.0,
          ratioY: 1.0),*/
      maxWidth: 512,
      maxHeight: 512,
    );
    _listener.getImage(croppedFile);
  }

  /*View dialog take photo*/
  showDialog(BuildContext context) {
    imagePicker.getImage(context);
  }
}

/*Get photo*/
abstract class ImagePickerListener {
  getImage(File? _image);
}
