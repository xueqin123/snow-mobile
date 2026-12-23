import 'package:imlib/data/db/model/snow_im_group_model.dart';
import 'package:imlib/data/db/model/snow_im_message_model.dart';
import 'package:imlib/data/db/model/snow_im_conversation_model.dart';
import 'package:imlib/data/db/model/snow_im_model.dart';

class SnowIMModelManager {
  static SnowIMModelManager? _instance;
  Map<String, SnowIMModel> _models = Map<String, SnowIMModel>();

  SnowIMModelManager._();

  static SnowIMModelManager getInstance() {
    return _instance ??= SnowIMModelManager._();
  }

  void init() {
    SnowIMConversationModel conversationModel = SnowIMConversationModel();
    register(conversationModel);
    SnowIMMessageModel messageModel = SnowIMMessageModel();
    register(messageModel);
    SnowIMGroupModel groupModel = SnowIMGroupModel();
    register(groupModel);
  }

  void register(SnowIMModel model) {
    _models[model.runtimeType.toString()] = model;
  }

  T getModel<T>() {
    return _models[T.toString()] as T;
  }
}
