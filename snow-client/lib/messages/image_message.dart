import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:imlib/imlib.dart';
import 'package:imlib/message/custom_message.dart';
import 'package:provider/provider.dart';
import 'package:snowclient/generated/l10n.dart';
import 'package:snowclient/pages/message/message_view_model.dart';

class ImageMessage extends CustomMessage {
  String? localPath;
  String? remoteUrl;
  String? base64;
  bool isOriginal = false;
  Uint8List? bytes;
  int? width;
  int? height;

  ImageMessage({this.localPath});

  @override
  void decode(String json) {
    Map<String, dynamic> map = jsonDecode(json);
    remoteUrl = map["remoteUrl"]?.toString();
    base64 = map["base64"]?.toString();
    isOriginal = map["isOriginal"] == true;
    width = map["width"]?.toInt();
    height = map["height"]?.toInt();
    bytes = base64Decode(base64 ?? '');
  }

  @override
  String encode() {
    Map<String, dynamic> map = Map();
    map["remoteUrl"] = remoteUrl;
    map["base64"] = base64;
    map["isOriginal"] = isOriginal;
    map["width"] = width;
    map["height"] = height;
    return jsonEncode(map);
  }
}

Widget buildImageMessageWidget(BuildContext context, CustomMessage customMessage) {
  SLog.i("ImageMessage buildImageMessageWidget ${customMessage.cid}");
  ImageMessage imageMessage = customMessage as ImageMessage;
  double? imageWidth = imageMessage.width?.toDouble();
  double? imageHeight = imageMessage.height?.toDouble();
  SLog.i("ImageMessage imageWidth $imageWidth imageHeight:$imageHeight");
  double maxwidth = imageWidth ?? 0;
  double maxHeight = imageHeight ?? 0;
  if ((imageWidth ?? 0) > 150.0) {
    maxwidth = 150.0;
    maxHeight = (imageHeight ?? 0) * maxwidth / (imageWidth ?? 1);
  }
  SLog.i("ImageMessage maxwidth $imageWidth imageWidth:$imageHeight");
  return Container(
    width: maxwidth,
    height: maxHeight,
    child: Stack(
      children: [
        Image.memory(imageMessage.bytes ?? Uint8List(0)),
        Align(
          alignment: Alignment.center,
          child: _buildProgress(context, customMessage),
        )
      ],
    ),
  );
}

Widget _buildProgress(BuildContext context, CustomMessage customMessage) {
  MessageViewModel viewModel = Provider.of<MessageViewModel>(context);
  return Visibility(
    visible: customMessage.status == SendStatus.SENDING || customMessage.status == SendStatus.PERSIST,
    child: Container(
      width: 40,
      height: 20,
      decoration: ShapeDecoration(
          color: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          )),
      child: ChangeNotifierProvider(
        create: (context) => viewModel.getProgressViewModel(customMessage.cid),
        child: Consumer(builder: (BuildContext context, ProgressViewModel progressViewModel, Widget? child) {
          return _buildProgressText(progressViewModel.progressInfo.progress);
        }),
      ),
    ),
  );
}

Widget _buildProgressText(int progress) {
  SLog.i("_buildProgressText $progress");
  return Text("$progress%");
}

String buildImageLast(String lastContent) {
  return S.current.image;
}

ImageMessage buildEmptyImageMessage() {
  return ImageMessage();
}
