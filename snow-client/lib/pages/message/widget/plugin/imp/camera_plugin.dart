import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:imlib/proto/message.pbenum.dart';
import 'package:imlib/utils/s_log.dart';
import 'package:provider/provider.dart';
import 'package:snowclient/generated/l10n.dart';
import 'package:snowclient/pages/message/widget/plugin/plugin.dart';

import '../../../message_view_model.dart';

class CameraPlugin extends Plugin {
  late ImagePicker imagePicker;

  @override
  Widget getIcon() {
    return Icon(Icons.camera_alt);
  }

  @override
  String getName() {
    return S.current.pluginCamera;
  }

  @override
  int getOrder() {
    return 1;
  }

  @override
  onClick(BuildContext context, String conversationId, ConversationType conversationType) async {
    MessageViewModel viewModel = Provider.of<MessageViewModel>(context);
    XFile? pickedFile = await imagePicker.pickImage(source: ImageSource.camera);
    SLog.i("camera file: $pickedFile");
    if (pickedFile != null && pickedFile.path.isNotEmpty) {
      viewModel.sendImageMessage(pickedFile.path);
    }
  }

  CameraPlugin() {
    imagePicker = ImagePicker();
  }
}
