library imlib;

export 'package:imlib/imlib.dart';
export 'package:imlib/utils/s_log.dart';
export 'package:imlib/data/db/entity/conversation_entity.dart';
import 'dart:async';

import 'package:imlib/core/snow_im_connect_manager.dart';
import 'package:imlib/core/snow_im_context.dart';
import 'package:imlib/data/db/entity/conversation_entity.dart';
import 'package:imlib/data/db/model/model_manager.dart';
import 'package:imlib/data/db/model/snow_im_conversation_model.dart';
import 'package:imlib/data/db/model/snow_im_group_model.dart';
import 'package:imlib/data/db/model/snow_im_message_model.dart';
import 'package:imlib/message/custom_message.dart';
import 'package:imlib/message/message_manager.dart';
import 'package:imlib/proto/message.pb.dart';

import 'data/db/entity/group_entity.dart';

typedef SendBlock = void Function(SendStatus status, CustomMessage customMessage);
typedef MessageProvider = CustomMessage Function();
typedef Prepare = Future<CustomMessage> Function(CustomMessage sendingMessage);

class SnowIMLib {
  static Future<void> init(String uid, String token) async {
    await SnowIMContext.getInstance().init(uid, token);
  }

  static Future<void> connect() async {
    return SnowIMConnectManager.getInstance().connect();
  }

  static void disConnect() {
    SnowIMConnectManager.getInstance().disConnect();
  }

  static Stream<ConnectStatus> getConnectStatusStream() {
    return SnowIMConnectManager.getInstance().getConnectStatusController().stream;
  }

  static Stream<CustomMessage> getCustomMessageStream() {
    return SnowIMContext.getInstance().getCustomMessageController().stream;
  }

  static Future<List<CustomMessage>> getHistoryMessage(String targetId, ConversationType conversationType, int beginId, int count) async {
    return SnowIMModelManager.getInstance().getModel<SnowIMMessageModel>().getSnowMessageList(targetId, conversationType, beginId, count);
  }

  static void updateMessageReadStatus(List<int> messageIds) {
    SnowIMModelManager.getInstance().getModel<SnowIMMessageModel>().updateMessageReadStatus(messageIds);
  }

  static Stream<List<Conversation>> getConversationStream() {
    return SnowIMContext.getInstance().getConversationListController().stream;
  }

  static Stream<int> getTotalUnReadCountStream() {
    return SnowIMModelManager.getInstance().getModel<SnowIMConversationModel>().getTotalUnReadController().stream;
  }

  static void sendMessage(String targetId, ConversationType type, CustomMessage customMessage, {SendBlock? block, Prepare? prepare}) {
    if (type == ConversationType.SINGLE) {
      sendSingleMessage(targetId, customMessage, block: block, prepare: prepare);
    } else if (type == ConversationType.GROUP) {
      sendGroupMessage(targetId, customMessage, block: block, prepare: prepare);
    }
  }

  static void sendSingleMessage(String targetId, CustomMessage customMessage, {SendBlock? block, Prepare? prepare}) {
    customMessage.conversationType = ConversationType.SINGLE;
    customMessage.type = customMessage.runtimeType.toString();
    customMessage.targetId = targetId;
    SnowIMContext.getInstance().sendCustomMessage(customMessage, block, prepare);
  }

  static void sendGroupMessage(String targetId, CustomMessage customMessage, {SendBlock? block, Prepare? prepare}) {
    customMessage.conversationType = ConversationType.GROUP;
    customMessage.type = customMessage.runtimeType.toString();
    customMessage.targetId = targetId;
    customMessage.conversationId = targetId;
    SnowIMContext.getInstance().sendCustomMessage(customMessage, block, prepare);
  }

  static void registerMessage(Type messageType, MessageProvider emptyProvider) {
    MessageManager.getInstance().registerMessageProvider(messageType, emptyProvider);
  }

  static String getCurrentUid() {
    return SnowIMContext.getInstance().selfUid;
  }

  static Future<GroupEntity?> createGroup(String name, String portraitUrl, List<String> memberUidList) async {
    return SnowIMModelManager.getInstance().getModel<SnowIMGroupModel>().createGroup(name, portraitUrl, memberUidList);
  }

  static Future<bool> dismissGroup(String groupId) {
    return SnowIMModelManager.getInstance().getModel<SnowIMGroupModel>().dismissGroup(groupId);
  }

  static Future<GroupEntity?> getGroupDetailByConversationId(String conversationId) async {
    return SnowIMModelManager.getInstance().getModel<SnowIMGroupModel>().getGroupDetailByConversationId(conversationId);
  }
}

enum SendStatus { SENDING, PERSIST, SUCCESS, FAILED }
enum ReadStatus { READ, UNREAD }
enum ConnectStatus { IDLE, CONNECTING, CONNECTED, DISCONNECTING, DISCONNECTED }
