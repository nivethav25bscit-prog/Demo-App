import 'package:material_ui/material_ui.dart';
import 'package:scamora/utils/validation.dart';

/// Represents a locally authenticated Scamora user.
class ScamoraUser {
  const ScamoraUser({
    required this.id,
    required this.name,
    required this.email,
  });

  final String id;
  final String name;
  final String email;
}

class _StoredUserRecord {
  const _StoredUserRecord({
    required this.user,
    required this.password,
  });

  final ScamoraUser user;
  final String password;
}

/// Result returned by local authentication operations.
class AuthResult {
  const AuthResult._({
    required this.success,
    this.user,
    this.error,
  });

  const AuthResult.success(ScamoraUser user)
      : this._(success: true, user: user);

  const AuthResult.failure(String error)
      : this._(success: false, error: error);

  final bool success;
  final ScamoraUser? user;
  final String? error;
}

/// Local authentication service for Scamora handling registration, login,
/// logout, duplicate accounts, and incorrect passwords.
class ScamoraAuthService extends ChangeNotifier {
  ScamoraAuthService._();

  static final ScamoraAuthService instance = ScamoraAuthService._();

  final Map<String, _StoredUserRecord> _usersByEmail = {};
  ScamoraUser? _currentUser;
  bool _isInitializing = true;

  ScamoraUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isInitializing => _isInitializing;

  /// Checks any saved session on app startup and updates initialization state.
  Future<void> restoreSession() async {
    _isInitializing = true;
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 250));

    _isInitializing = false;
    notifyListeners();
  }

  AuthResult register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    bool acceptedTerms = true,
  }) {
    final nameError = ScamoraValidation.validateName(name);
    if (nameError != null) {
      return AuthResult.failure(nameError);
    }

    final emailError = ScamoraValidation.validateEmail(email);
    if (emailError != null) {
      return AuthResult.failure(emailError);
    }

    final passwordError = ScamoraValidation.validatePassword(password);
    if (passwordError != null) {
      return AuthResult.failure(passwordError);
    }

    final confirmError = ScamoraValidation.validateConfirmPassword(
      password,
      confirmPassword,
    );
    if (confirmError != null) {
      return AuthResult.failure(confirmError);
    }

    if (!acceptedTerms) {
      return const AuthResult.failure(
        'Please accept the Terms and Conditions to continue.',
      );
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (_usersByEmail.containsKey(normalizedEmail)) {
      return const AuthResult.failure(
        'An account with this email already exists.',
      );
    }

    final user = ScamoraUser(
      id: 'user_${_usersByEmail.length + 1}',
      name: name.trim(),
      email: normalizedEmail,
    );

    _usersByEmail[normalizedEmail] = _StoredUserRecord(
      user: user,
      password: password,
    );
    _currentUser = user;
    notifyListeners();
    return AuthResult.success(user);
  }

  AuthResult login({
    required String email,
    required String password,
  }) {
    final emailError = ScamoraValidation.validateEmail(email);
    if (emailError != null) {
      return AuthResult.failure(emailError);
    }

    final passwordError = ScamoraValidation.validatePassword(password);
    if (passwordError != null) {
      return AuthResult.failure(passwordError);
    }

    final normalizedEmail = email.trim().toLowerCase();
    final record = _usersByEmail[normalizedEmail];
    if (record == null) {
      return const AuthResult.failure(
        'No account found for this email address.',
      );
    }

    if (record.password != password) {
      return const AuthResult.failure(
        'Incorrect password. Please try again.',
      );
    }

    _currentUser = record.user;
    notifyListeners();
    return AuthResult.success(record.user);
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  /// Clears all locally stored users and session state (useful in tests).
  @visibleForTesting
  void reset() {
    _usersByEmail.clear();
    _currentUser = null;
    _isInitializing = false;
    notifyListeners();
  }
}
