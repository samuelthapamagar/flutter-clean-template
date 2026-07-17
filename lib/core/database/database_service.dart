import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/param/login_param.dart';

import 'database_constants.dart';

@lazySingleton
class DatabaseService {
  static Box? _box;
  static Future<Box>? _openBoxFuture;

  static final _storage = FlutterSecureStorage(
    aOptions: const AndroidOptions(encryptedSharedPreferences: true),
    mOptions: MacOsOptions(
      accountName: AppleOptions.defaultAccountName,
      // synchronizable: true,
    ),
  );

  static Future<void> init() async {
    await Hive.initFlutter();
  }

  static void dispose() async {
    _box?.close();
  }

  Future<Box> get getHiveBox async {
    if (_box?.isOpen == true) return _box!;

    // Ensures if multiple calls happen, they all wait for the same 'open' action
    _openBoxFuture ??= Hive.openBox(DatabaseConstants.boxName);
    _box = await _openBoxFuture;
    return _box!;
  }

  Future<void> saveRefreshToken(String value) async {
    await _storage.write(key: DatabaseConstants.refreshToken, value: value);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: DatabaseConstants.refreshToken);
  }

  Future<void> deleteRefreshToken() async {
    await _storage.delete(key: DatabaseConstants.refreshToken);
  }

  Future<void> saveAccessToken(String value) async {
    await _storage.write(key: DatabaseConstants.accessToken, value: value);
  }

  Future<String?> getAccessToken() async {
    return await _storage.read(key: DatabaseConstants.accessToken);
  }

  Future<void> removeAccessToken() async {
    await _storage.delete(key: DatabaseConstants.accessToken);
  }

  Future<void> saveUser(UserModel user) async {
    final Box box = await getHiveBox;
    await box.put(DatabaseConstants.user, user.toJson());
  }

  Future<UserModel?> getUser() async {
    final Box box = await getHiveBox;
    final res = await box.get(DatabaseConstants.user);
    if (res != null) {
      return UserModel.fromJson(Map<String, dynamic>.from(res));
    } else {
      return null;
    }
  }

  Future<void> removeUser() async {
    final Box box = await getHiveBox;
    await box.delete(DatabaseConstants.user);
  }

  Future<bool> checkBiometricsStatus() async {
    final Box box = await getHiveBox;
    final status = await box.get(
      DatabaseConstants.biometricStatus,
      defaultValue: false,
    );
    return status;
  }

  Future<void> setBiometricsStatus(bool status) async {
    final Box box = await getHiveBox;
    await box.put(DatabaseConstants.biometricStatus, status);
  }

  Future<void> saveLoginCredentials(LoginParam param) async {

    await _storage.write(
      key: DatabaseConstants.userPassword,
      value: param.password,
    );
    await _storage.write(
      key: DatabaseConstants.phoneNumber,
      value: param.email,
    );
  }

  Future<LoginParam> getLoginCredentials() async {
    final password = await _storage.read(key: DatabaseConstants.userPassword);
    final phone = await _storage.read(key: DatabaseConstants.phoneNumber);
    // print('LoginCredentials');
    // print(clientId);
    // print(password);
    // print(phone);
    return LoginParam(
      password: password ?? '',
      email: phone ?? '',
    );
  }

  Future<void> removeLoginCredentials() async {
    final Box box = await getHiveBox;
    await box.delete(DatabaseConstants.userPassword);
    await box.delete(DatabaseConstants.phoneNumber);
  }
}
