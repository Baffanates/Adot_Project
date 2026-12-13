import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/features/settings/data/models/user_model.dart';
import 'package:hive/hive.dart';

abstract class SettingLocalDataSource {
  Future<UserModel> getUserProfile();
  Future<void> updateUserProfile({required UserModel model});
  Future<void> addUserProfile({required UserModel model});
  Future<void> deleteUserProfile();
}

class SettingLocalDataSourceImpl implements SettingLocalDataSource {
  @override
  Future<void> updateUserProfile({required UserModel model}) async {
    try {
      var box = await Hive.openBox(userBox);
      box.put('user', model.toJson());
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<UserModel> getUserProfile() async {
    try {
      var box = await Hive.openBox(userBox);
      var user = await box.get('user');
      if (user == null) {
        throw Exception();
      }
      return UserModel.fromJson(user);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> addUserProfile({required UserModel model}) async {
    try {
      var box = await Hive.openBox(userBox);
      box.put('user', model.toJson());
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> deleteUserProfile() async {
    try {
      var box = await Hive.openBox(userBox);
      box.delete('user');
      return Future.value();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
