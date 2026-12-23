import '../imlib.dart';

class MessageManager {
  static MessageManager? _instance;

  MessageManager._();

  static MessageManager getInstance() {
    return _instance ??= MessageManager._();
  }

  Map<String, MessageProvider> _messageMap = <String, MessageProvider>{};

  void registerMessageProvider(Type messageType, MessageProvider messageProvider) {
    _messageMap[messageType.toString()] = messageProvider;
  }

  MessageProvider? getMessageProvider(String type) {
    return _messageMap[type];
  }
}
