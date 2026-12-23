import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:snowclient/data/entity/user_entity.dart';
import 'package:snowclient/data/model/contact_model.dart';
import 'package:snowclient/data/model/model_manager.dart';

class ContactViewModel extends ChangeNotifier {
  late ContactModel contactModel;

  ContactViewModel() {
    contactModel = ModelManager.getInstance().getModel<ContactModel>();
  }

  StreamController<List<UserEntity>> getAllUserController() {
    return contactModel.getAllUserController();
  }
}
