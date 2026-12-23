import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:imlib/imlib.dart';
import 'package:snowclient/data/entity/login_user_info.dart';
import 'package:snowclient/data/model/login_model.dart';
import 'package:snowclient/data/model/model_manager.dart';
import 'package:snowclient/generated/l10n.dart';
import 'package:snowclient/uitls/common_utils.dart';

class LoginViewModel with ChangeNotifier {
  LoginStatus _loginStatus = LoginStatus.IDLE;
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  late StreamController<LoginUserInfo> _loginController;
  late StreamController<String> _toastController;

  LoginStatus get loginStatus => _loginStatus;

  TextEditingController get phoneController => _phoneController;

  TextEditingController get passwordController => _passwordController;

  Stream<LoginUserInfo> getLoginUserInfoStream() {
    _loginController = StreamController<LoginUserInfo>();
    return _loginController.stream;
  }

  Stream<String> getToastStream() {
    _toastController = StreamController<String>();
    return _toastController.stream;
  }

  //账号密码登录
  Future<void> loginByPassWord() async {
    SLog.i("login()");
    _updateLoginStatus(LoginStatus.LOGGING);
    String phoneNumber = _phoneController.text;
    String password = _passwordController.text;
    SLog.i("phoneNumber: $phoneNumber password: $password");
    if (!CommonUtils.isChinaPhoneLegal(phoneNumber) || password.isEmpty) {
      _updateLoginStatus(LoginStatus.LOGIN_FAILED);
      _toastController.sink.add(S.current.loginError);
      return;
    }
    LoginModel loginModel = ModelManager.getInstance().getModel<LoginModel>();
    LoginUserInfo? loginUserInfo = await loginModel.loginByPassWord(phoneNumber, password);
    SLog.i("loginByPassWord() loginUserInfo:$loginUserInfo");
    if (loginUserInfo == null) {
      _updateLoginStatus(LoginStatus.LOGIN_FAILED);
      _toastController.sink.add(S.current.loginHttpError);
    } else {
      _updateLoginStatus(LoginStatus.LOGIN_SUCCESS);
      _loginSuccess(loginUserInfo);
    }
  }

  void _loginSuccess(LoginUserInfo loginUserInfo) {
    _toastController.sink.add(S.current.loginSuccess);
    _loginController.sink.add(loginUserInfo);
  }

  void _updateLoginStatus(LoginStatus state) {
    _loginStatus = state;
    SLog.i("_updateLoginStatus() _loginStatus: $_loginStatus");
    notifyListeners();
  }

  void close() {
    _loginController.close();
    _toastController.close();
  }

  void setLoginData(String phoneNumber, String password) {
    _phoneController.text = phoneNumber;
    _passwordController.text = password;
  }
}

enum LoginStatus {
  IDLE,
  LOGGING, //登录中
  LOGIN_SUCCESS, //登录成功
  LOGIN_FAILED
}
