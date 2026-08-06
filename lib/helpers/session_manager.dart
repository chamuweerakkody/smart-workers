import 'package:smart_workers/database/database_helper.dart';

class SessionManager {
  static Map<String, dynamic>? _currentUser;

  static void setCurrentUser(Map<String, dynamic> user) {
    _currentUser = Map<String, dynamic>.from(user);
    // Persist session to SQLite database offline
    DatabaseHelper.instance.saveActiveSession(user['id']);
  }

  static Map<String, dynamic>? get currentUser => _currentUser;

  static bool get isLoggedIn => _currentUser != null;

  static int get userId => _currentUser?['id'] ?? 0;

  static String get userName => _currentUser?['name'] ?? 'User';

  static String get userPhone => _currentUser?['phone'] ?? '';

  static String get userEmail => _currentUser?['email'] ?? '';

  static String get userRole => _currentUser?['role'] ?? 'Smart User';

  static String get userProfilePicture => _currentUser?['profile_picture'] ?? 'default';

  static String get userIdNumber => _currentUser?['id_number'] ?? '';

  static void updateProfilePicture(String avatarType) {
    if (_currentUser != null) {
      _currentUser = Map<String, dynamic>.from(_currentUser!)..['profile_picture'] = avatarType;
    }
  }

  static void updatePersonalInfo({
    required String name,
    required String email,
    required String phone,
    required String idNumber,
  }) {
    if (_currentUser != null) {
      _currentUser = Map<String, dynamic>.from(_currentUser!)
        ..['name'] = name
        ..['email'] = email
        ..['phone'] = phone
        ..['id_number'] = idNumber;
    }
  }

  static void logout() {
    _currentUser = null;
    // Clear session from SQLite database offline
    DatabaseHelper.instance.clearActiveSession();
  }

  static Future<bool> restoreSession() async {
    try {
      final user = await DatabaseHelper.instance.getActiveSessionUser();
      if (user != null) {
        _currentUser = Map<String, dynamic>.from(user);
        return true;
      }
    } catch (e) {
      // Handle potential initialization error gracefully
    }
    return false;
  }
}
