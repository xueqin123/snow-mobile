import 'package:imlib/proto/message.pb.dart';

class ChatItemEntity {
  String conversationId = '';
  String chatName = '';
  String targetId = '';
  ConversationType chatType = ConversationType.SINGLE;
  String portrait = '';
  String lastName = '';
  String lastContent = '';
  int unReadCount = 0;
  int? lastTime;
}
