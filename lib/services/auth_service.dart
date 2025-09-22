import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  static const _kIsLoggedIn = 'isLoggedIn';
  static const _kUsers = 'users';
  static const _kCurrentUser = 'currentUser';

  Future<SharedPreferences> _prefs() => SharedPreferences.getInstance();

  Future<bool> isLoggedIn() async {
    final p = await _prefs();
    return p.getBool(_kIsLoggedIn) ?? false;
  }

  Future<void> logout() async {
    final p = await _prefs();
    await p.setBool(_kIsLoggedIn, false);
    await p.remove(_kCurrentUser);
  }

  Future<String?> currentEmail() async {
    final p = await _prefs();
    return p.getString(_kCurrentUser);
  }

  Future<String?> currentName() async {
    final p = await _prefs();
    final email = p.getString(_kCurrentUser);
    if (email == null) return null;
    final usersJson = p.getString(_kUsers);
    if (usersJson == null) return null;
    final Map<String, dynamic> users = json.decode(usersJson);
    return users[email]?['name'];
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final p = await _prefs();
    final usersJson = p.getString(_kUsers);
    Map<String, dynamic> users = usersJson != null
        ? json.decode(usersJson)
        : {};

    if (users.containsKey(email)) return false;

    users[email] = {'name': name.trim(), 'password': password};
    await p.setString(_kUsers, json.encode(users));
    await p.setBool(_kIsLoggedIn, true);
    await p.setString(_kCurrentUser, email);
    return true;
  }

  Future<bool> login({required String email, required String password}) async {
    final p = await _prefs();
    final usersJson = p.getString(_kUsers);
    if (usersJson == null) return false;

    final Map<String, dynamic> users = json.decode(usersJson);
    if (!users.containsKey(email)) return false;
    if (users[email]['password'] != password) return false;

    await p.setBool(_kIsLoggedIn, true);
    await p.setString(_kCurrentUser, email);
    return true;
  }

  Future<void> updateProfile({
    required String name,
    required String email,
  }) async {
    final p = await _prefs();
    final current = p.getString(_kCurrentUser);
    if (current == null) return;

    final usersJson = p.getString(_kUsers);
    if (usersJson == null) return;
    Map<String, dynamic> users = json.decode(usersJson);

    if (current != email) users.remove(current);

    users[email] = {
      'name': name.trim(),
      'password': users[current]?['password'] ?? '',
    };
    await p.setString(_kUsers, json.encode(users));
    await p.setString(_kCurrentUser, email);
  }
}
