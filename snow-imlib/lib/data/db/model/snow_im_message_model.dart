import 'dart:async';

import 'package:imlib/core/snow_im_context.dart';
import 'package:imlib/data/db/dao/snow_im_dao_manager.dart';
import 'package:imlib/data/db/dao/snow_im_message_dao.dart';
import 'package:imlib/data/db/entity/conversation_entity.dart';
import 'package:imlib/data/db/model/model_manager.dart';
import 'package:imlib/data/db/model/snow_im_conversation_model.dart';
import 'package:imlib/data/db/model/snow_im_model.dart';
import 'package:imlib/imlib.dart';
import 'package:imlib/message/custom_message.dart';
import 'package:imlib/proto/message.pb.dart';

class SnowIMMessageModel extends SnowIMModel {
  late SnowIMMessageDao messageDao;
  late SnowIMConversationModel conversationModel;
  Map<String, String> targetMap = Map();

  SnowIMMessageModel() {
    messageDao = SnowIMDaoManager.getInstance().getDao<SnowIMMessageDao>();
    conversationModel = SnowIMModelManager.getInstance().getModel<SnowIMConversationModel>();
  }

  Future<void> saveReceivedMessageContent(String conversationId, MessageContent messageContent) async {
    await messageDao.saveReceiveSnowMessage(conversationId, messageContent);
    CustomMessage? customMessage = await messageDao.getCustomMessageByMessageId(messageContent.id.toInt());
    if (customMessage == null) return;
    Conversation? conversation = await conversationModel.getConversationByConversationId(customMessage.conversationId);
    if (conversation == null) return;
    if (conversation.type == ConversationType.SINGLE) {
      customMessage.targetId = conversation.uidList.where((element) => element != SnowIMContext.getInstance().selfUid).first;
      customMessage.conversationId = conversation.conversationId;
    } else {
      customMessage.targetId = conversation.conversationId;
      customMessage.conversationId = conversation.conversationId;
    }
    SnowIMContext.getInstance().getCustomMessageController().sink.add(customMessage);
  }

  Future<void> saveSnowMessageList(String conversationId, List<MessageContent> messageContentList, int unReadCount) async {
    await messageDao.saveSnowMessageList(conversationId, messageContentList, unReadCount);
    conversationModel.onUnReadCountChanged();
  }

  Future<void> updateMessageReadStatus(List<int> messageIdList) async {
    await messageDao.updateMessageReadStatus(messageIdList);
    conversationModel.onUnReadCountChanged();
  }

  Future<List<CustomMessage>> getSnowMessageList(String targetId, ConversationType conversationType, int beginId, int count) async {
    String conversationId = targetId;
    if (conversationType == ConversationType.SINGLE) {
      String? temp = targetMap[targetId];
      if (temp != null) {
        conversationId = temp;
      } else {
        Conversation? conversation = await conversationModel.getSingleConversationByTarget(targetId);
        if (conversation == null) {
          return <CustomMessage>[];
        }
        conversationId = conversation.conversationId;
        targetMap[targetId] = conversationId;
      }
    }
    return await messageDao.getCustomMessageList(conversationId, beginId);
  }

  Future<void> insertSendMessage(String toUserId, CustomMessage customMessage) async {
    await messageDao.insertSendMessage(toUserId, customMessage);
  }

  Future<CustomMessage?> updateSendMessage(int messageId, String conversationId, SendStatus status, int cid) async {
    await messageDao.updateSendMessage(messageId, conversationId, status, cid);
    CustomMessage? customMessage = await getCustomMessageById(messageId);
    return customMessage;
  }

  Future<CustomMessage?> getCustomMessageById(int messageId) {
    return messageDao.getCustomMessageByMessageId(messageId);
  }
}
