import 'dart:async';

import 'package:imlib/imlib.dart';
import 'package:snowclient/data/db/dao/dao_manager.dart';
import 'package:snowclient/data/db/dao/user_dao.dart';
import 'package:snowclient/data/entity/req_user_entity.dart';
import 'package:snowclient/data/entity/user_entity.dart';
import 'package:snowclient/data/model/notifier.dart';
import 'package:snowclient/data/model/base_model.dart';
import 'package:snowclient/rest/http_manager.dart';
import 'package:snowclient/rest/service/upload_service.dart';
import 'package:snowclient/rest/service/user_service.dart';

class ContactModel extends BaseModel {
  late UserDao _userDao;
  late UserService _userService;
  late UploadService _uploadService;
  List<Notifier> _notifierList = <Notifier>[];

  ContactModel() {
    _userDao = DaoManager.getInstance().getDao<UserDao>();
    _userService = HttpManager.getInstance().getService<UserService>();
    _uploadService = HttpManager.getInstance().getService<UploadService>();
  }

  StreamController<List<UserEntity>> getAllUserController() {
    UserAllNotifier notifier = UserAllNotifier();
    _notifierList.add(notifier);
    _updateAllUsersFromServer();
    return notifier.streamController;
  }

  Future<List<UserEntity>> getAllUserList() async {
    return _userDao.getAllUserList();
  }

  UserEntity getCurrentUser() {
    return _userDao.currentUser;
  }

  StreamController<UserEntity> getUserController(String uid) {
    UserNotifier notifier = UserNotifier(uid);
    _notifierList.add(notifier);
    _postStreamData();
    return notifier.streamController;
  }

  Future<void> _updateAllUsersFromServer() async {
    _postStreamData();
  }

  Future<void> syncUserData() async {
    List<UserEntity>? userList = await _userService.getAllUserList();
    if (userList != null) {
      await _userDao.saveUserList(userList);
    }
  }

  Future<void> _updateUserFromServer(String uid) async {
    print("_updateUserFromServer uid:$uid");
    UserEntity? userEntity = await _userService.getUserByUid(uid);
    if (userEntity != null) {
      await _userDao.saveUser(userEntity);
    }
    _postStreamData();
  }

  Future<String?> upDataUserPortrait(String uid, String path) async {
    String? url = await _uploadService.upLoadImage(path);
    ReqUserEntity reqUserEntity = ReqUserEntity();
    reqUserEntity.portrait = url ?? '';
    bool isSuccess = await _userService.updateUserByUid(uid, reqUserEntity);
    if (isSuccess) {
      _updateUserFromServer(uid);
      return url;
    }
    return null;
  }

  void _postStreamData() {
    _notifierList.removeWhere((element) => element.streamController.isClosed);
    SLog.i("ContactModel _notifyChange() rest of controller size: ${_notifierList.length}");
    _notifierList.forEach((element) {
      element.post();
    });
  }

  Future<UserEntity?> getUserById(String uid) async {
    UserDao userDao = DaoManager.getInstance().getDao<UserDao>();
    return userDao.getUserById(uid);
  }
}

class UserAllNotifier extends Notifier<List<UserEntity>> {
  @override
  Future<void> post() async {
    UserDao userDao = DaoManager.getInstance().getDao<UserDao>();
    List<UserEntity> userList = await userDao.getAllUserList();
    if (!streamController.isClosed) {
      streamController.sink.add(userList);
    }
  }
}

class UserNotifier extends Notifier<UserEntity> {
  String uid;

  UserNotifier(this.uid);

  @override
  Future<void> post() async {
    UserDao userDao = DaoManager.getInstance().getDao<UserDao>();
    UserEntity? userEntity = await userDao.getUserById(uid);
    if (userEntity != null && !streamController.isClosed) {
      streamController.sink.add(userEntity);
    }
  }
}
