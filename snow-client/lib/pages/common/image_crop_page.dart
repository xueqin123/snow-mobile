import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:snowclient/generated/l10n.dart';

class ImageCropPage extends StatelessWidget {
  static const String ORIGIN_FILE_PATH = "origin_file_path";

  @override
  Widget build(BuildContext context) {
    final Map<dynamic, dynamic> args = ModalRoute.of(context)!.settings.arguments as Map<dynamic, dynamic>;
    String originFilePath = args[ImageCropPage.ORIGIN_FILE_PATH] as String;
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).cropPortrait),
        actions: [IconButton(icon: Icon(Icons.check), onPressed: () => _startCrop(context, originFilePath))],
      ),
      body: Container(color: Colors.black),
    );
  }

  Future<void> _startCrop(BuildContext context, String originFilePath) async {
    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: originFilePath,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(toolbarTitle: S.current.cropPortrait, cropStyle: CropStyle.circle),
        IOSUiSettings(title: S.current.cropPortrait, cropStyle: CropStyle.circle),
      ],
    );
    if (croppedFile != null) {
      Navigator.pop(context, croppedFile.path);
    } else {
      Navigator.pop(context, null);
    }
  }
}
