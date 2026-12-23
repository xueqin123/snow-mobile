import 'package:imlib/imlib.dart';
import 'package:imlib/proto/message.pb.dart';

abstract class CustomMessage {
  int id = 0;
  String uid = '';
  int cid = 0;
  String type = '';
  String targetId = '';
  String conversationId = '';
  ConversationType conversationType = ConversationType.SINGLE;
  int time = 0;
  Direction direction = Direction.SEND;
  SendStatus status = SendStatus.SENDING;
  String content = '';

  String encode();

  void decode(String json);
}

enum Direction { SEND, RECEIVE }
