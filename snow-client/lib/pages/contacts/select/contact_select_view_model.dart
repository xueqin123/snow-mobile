import 'package:flutter/material.dart';
import 'package:imlib/data/db/entity/group_entity.dart';
import 'package:imlib/imlib.dart';
import 'package:snowclient/data/entity/user_entity.dart';
import 'package:snowclient/data/model/contact_model.dart';
import 'package:snowclient/data/model/model_manager.dart';

class ContactSelectViewModel with ChangeNotifier {
  late ContactModel contactModel;
  List<CheckUserWrapper> data = <CheckUserWrapper>[];

  ContactSelectViewModel() {
    contactModel = ModelManager.getInstance().getModel<ContactModel>();
    loadUserList();
  }

  Future<void> loadUserList() async {
    List<UserEntity> userList = await contactModel.getAllUserList();
    print("ContactSelectViewModel userList.length:${userList.length}");
    data = userList.map((e) => _buildCheckWrapper(e)).toList();
    notifyListeners();
  }

  CheckUserWrapper _buildCheckWrapper(UserEntity userEntity) {
    return CheckUserWrapper(userEntity);
  }

  void trigger(int index) {
    data[index].isCheck = !data[index].isCheck;
    notifyListeners();
  }

  Future<GroupEntity?> createGroup() async {
    List<String> memberIds = <String>[];
    String name = "";
    data.forEach((element) {
      if (element.isCheck) {
        memberIds.add(element.userEntity.uid);
        name += ("," + element.userEntity.name);
      }
    });
    if (memberIds.isEmpty || name.isEmpty || memberIds.length < 3) {
      return null;
    }
    String groupName = name.substring(1, name.length);
    return SnowIMLib.createGroup(groupName, "fake", memberIds);
  }
}

class CheckUserWrapper {
  bool isCheck = false;
  UserEntity userEntity;

  CheckUserWrapper(this.userEntity);
}
