import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/database/database_service.dart';
import 'package:flutter_clean_template/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/param/login_param.dart';

@lazySingleton
class UserServices {
  final DatabaseService databaseService;

  UserServices({required this.databaseService});

  final ValueNotifier<UserModel?> _user = ValueNotifier(null);

  ValueNotifier<UserModel?> get user => _user;

  Future<void> initialize() async {
    final tempUser = await databaseService.getUser();
    _user.value = tempUser;
  }

  Future<void> saveUser(UserModel user) async {
    await databaseService.saveUser(user);
    _user.value = user;
  }

  Future<void> removeUser() async {
    _user.value = null;
    await databaseService.removeUser();
  }
}
