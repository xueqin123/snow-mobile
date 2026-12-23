import 'package:snowclient/generated/json/base/json_convert_content.dart';

class ReqRegisterEntity with JsonConvert<ReqRegisterEntity> {
  String name = '';
  String username = '';
  int type = 0;
  String password = '';
  String portrait = '';
}
