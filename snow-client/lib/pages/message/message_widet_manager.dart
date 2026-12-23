import 'package:flutter/cupertino.dart';
import 'package:imlib/message/custom_message.dart';

typedef MessageWidgetProvider = Widget Function(BuildContext context, CustomMessage customMessage);
typedef ConversationContentProvider = String Function(String lastContent);

class MessageWidgetManager {
  static MessageWidgetManager? _instance;

  MessageWidgetManager._();

  static MessageWidgetManager getInstance() {
    return _instance ??= MessageWidgetManager._();
  }

  Map<String, MessageWidgetProvider> _messageWidgetMap = Map();
  Map<String, ConversationContentProvider> _conversationContentMap = Map();

  void registerMessageWidgetProvider(Type messageType, MessageWidgetProvider provider) {
    _messageWidgetMap[messageType.toString()] = provider;
  }

  void registerConversationContentProvider(Type messageType, ConversationContentProvider provider) {
    _conversationContentMap[messageType.toString()] = provider;
  }

  ConversationContentProvider? getConversationContentProvider(String type) {
    return _conversationContentMap[type];
  }

  MessageWidgetProvider? getMessageWidgetProvider(String type) {
    return _messageWidgetMap[type];
  }
}
