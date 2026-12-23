import 'package:imlib/proto/message.pb.dart';

class Conversation {
  String conversationId = '';
  ConversationType type = ConversationType.SINGLE;
  List<String> uidList = <String>[];
  String groupId = '';
  int readMsgId = 0;
  int lastId = 0;
  String lastUid = '';
  String lastType = '';
  String lastContent = '';
  int lastTime = 0;
  int time = 0;
  int unReadCount = 0;

  String getUidListString() {
    String uids = "";
    uidList.forEach((element) {
      uids += "$element,";
    });
    if (uids.isEmpty) return "";
    return uids.substring(0, uids.length - 1);
  }

  void setUidListString(String uids) {
    uidList = uids.split(",");
  }
}
