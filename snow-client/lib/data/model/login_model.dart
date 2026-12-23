import 'package:imlib/imlib.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snowclient/data/db/dao/dao_manager.dart';
import 'package:snowclient/data/entity/login_user_info.dart';
import 'package:snowclient/data/entity/rsp_login_entity.dart';
import 'package:snowclient/data/model/contact_model.dart';
import 'package:snowclient/data/model/base_model.dart';
import 'package:snowclient/messages/image_message.dart';
import 'package:snowclient/messages/text_message.dart';
import 'package:snowclient/pages/message/message_widet_manager.dart';
import 'package:snowclient/pages/message/widget/plugin/imp/camera_plugin.dart';
import 'package:snowclient/pages/message/widget/plugin/imp/image_plugin.dart';
import 'package:snowclient/pages/message/widget/plugin/plugin_manager.dart';
import 'package:snowclient/rest/http_manager.dart';
import 'package:snowclient/rest/service/login_service.dart';
import 'package:snowclient/uitls/common_utils.dart';
import 'package:snowclient/uitls/constans.dart';
import 'package:snowclient/upload/uploader.dart';

import 'model_manager.dart';

class LoginModel extends BaseModel {
  //账号密码登录
  Future<LoginUserInfo?> loginByPassWord(String userName, String password) async {
    RspLoginEntity? rspLoginEntity = await HttpManager.getInstance().getService<LoginService>().login(userName, password);
    SLog.i("loginByPassWord  rspLoginEntity:$rspLoginEntity");
    if (rspLoginEntity == null) {
      return null;
    }
    String currentUid = rspLoginEntity.uid;
    String token = rspLoginEntity.token;
    SharedPreferences preferences = await SharedPreferences.getInstance();
    if (token.isNotEmpty && currentUid.isNotEmpty) {
      preferences.setString(Constants.PREFERENCE_TOKEN, token);
      preferences.setString(Constants.PREFERENCE_LOGIN_UID, currentUid);
      preferences.setString(Constants.PREFERENCE_LOGIN_TIME, CommonUtils.currentTime().toString());
      await _initApp(currentUid, token);
      return LoginUserInfo(currentUid, token);
    } else {
      return null;
    }
  }

  //缓存登录相关逻辑
  Future<LoginUserInfo?> loginByCache() async {
    SLog.i("SplashPage loginByCache");
    await HttpManager.getInstance().init();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? token = preferences.getString(Constants.PREFERENCE_TOKEN);
    String? currentUid = preferences.getString(Constants.PREFERENCE_LOGIN_UID);
    String? lastLoginTime = preferences.getString(Constants.PREFERENCE_LOGIN_TIME);
    if (token == null || lastLoginTime == null || currentUid == null || CommonUtils.currentTime() - int.parse(lastLoginTime) > Constants.TOKEN_VALID_TIME) {
      return null;
    } else {
      await _initApp(currentUid, token);
      return LoginUserInfo(currentUid, token);
    }
  }

  Future<void> _initApp(String uid, String token) async {
    SLog.i("_initApp start uid:$uid token:$token");
    await SnowIMLib.init(uid, token);
    await _initMessages();
    await DaoManager.getInstance().init(uid);
    ModelManager.getInstance().init();
    PluginManager.getInstance().addPlugin(ImagePlugin());
    PluginManager.getInstance().addPlugin(CameraPlugin());
    await ModelManager.getInstance().getModel<ContactModel>().syncUserData();
    await SnowIMLib.connect();
    UpLoader.getInstance().init(uid);
    SLog.i("_initApp end");
  }

  Future<void> _initMessages() async {
    //textMessage
    SnowIMLib.registerMessage(TextMessage, buildEmptyTextMessage);
    MessageWidgetManager.getInstance().registerMessageWidgetProvider(TextMessage, buildTextMessageWidget);
    MessageWidgetManager.getInstance().registerConversationContentProvider(TextMessage, buildTextLast);

    //imageMessage
    SnowIMLib.registerMessage(ImageMessage, buildEmptyImageMessage);
    MessageWidgetManager.getInstance().registerMessageWidgetProvider(ImageMessage, buildImageMessageWidget);
    MessageWidgetManager.getInstance().registerConversationContentProvider(ImageMessage, buildImageLast);
  }
}
