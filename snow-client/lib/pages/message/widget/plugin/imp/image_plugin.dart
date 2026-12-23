import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:imlib/imlib.dart';
import 'package:imlib/proto/message.pb.dart';
import 'package:imlib/utils/s_log.dart';
import 'package:provider/provider.dart';
import 'package:snowclient/data/model/message_model.dart';
import 'package:snowclient/data/model/model_manager.dart';
import 'package:snowclient/generated/l10n.dart';
import 'package:snowclient/pages/message/message_view_model.dart';
import 'package:snowclient/pages/message/widget/plugin/plugin.dart';
import 'package:snowclient/rest/service/upload_service.dart';

class ImagePlugin extends Plugin {
  late UploadService uploadService;
  late ImagePicker imagePicker;
  late MessageModel messageModel;

  ImagePlugin() {
    imagePicker = ImagePicker();
    messageModel = ModelManager.getInstance().getModel<MessageModel>();
  }

  @override
  Widget getIcon() {
    return Icon(Icons.insert_photo);
  }

  @override
  String getName() {
    return S.current.pluginImage;
  }

  @override
  onClick(BuildContext context, String conversationId, ConversationType type) async {
    MessageViewModel viewModel = Provider.of<MessageViewModel>(context);
    XFile? pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    SLog.i("gallery file: $pickedFile messageModel:$messageModel");
    if (pickedFile != null && pickedFile.path.isNotEmpty) {
      viewModel.sendImageMessage(pickedFile.path);
    }
  }

  @override
  int getOrder() {
    return 0;
  }
}
