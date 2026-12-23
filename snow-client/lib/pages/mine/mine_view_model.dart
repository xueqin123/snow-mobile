import 'dart:async';

import 'package:flutter/material.dart';
import 'package:snowclient/data/entity/user_entity.dart';
import 'package:snowclient/data/model/contact_model.dart';
import 'package:snowclient/data/model/model_manager.dart';

class MineViewModel with ChangeNotifier {
  late ContactModel contactModel;

  MineViewModel() {
    contactModel = ModelManager.getInstance().getModel<ContactModel>();
  }

  StreamController<UserEntity> getMineEntityController() {
    UserEntity userEntity = contactModel.getCurrentUser();
    return contactModel.getUserController(userEntity.uid);
  }

  Future<String?> updatePortrait(String path) async {
    UserEntity userEntity = contactModel.getCurrentUser();
    return contactModel.upDataUserPortrait(userEntity.uid, path);
  }
}
