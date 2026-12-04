import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

enum UserState { initial, loading, loaded, error }

class UserProvider extends ChangeNotifier {
  final UserService _service = UserService();

  List<UserModel> _users = [];
  UserState _state = UserState.initial;
  String _errorMessage = '';

  List<UserModel> get users => _users;
  UserState get state => _state;
  String get errorMessage => _errorMessage;

  Future<void> loadUsers() async {
    _state = UserState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = await _service.fetchUsers();
      _state = UserState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = UserState.error;
    }

    notifyListeners();
  }
}