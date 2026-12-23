import 'package:imlib/message/custom_message.dart';

class VoiceMessage extends CustomMessage {
  String localPath = '';
  String remoteUrl = '';
  int duration = 0;

  @override
  void decode(String json) {}

  @override
  String encode() {
    return '';
  }
}
