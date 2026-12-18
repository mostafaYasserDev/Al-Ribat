import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/security/app_security.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Centralized Google Sign-In & OAuth2 HTTP client with incremental scopes.
/// Keeps all Google APIs isolated behind one auth abstraction.
abstract final class GoogleAccountService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: const ['email', 'profile'],
  );

  static final Map<String, Set<String>> _grantedScopesByAccount = {};

  static bool get isFirebaseAvailable {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static FirebaseAuth? get _auth {
    if (!isFirebaseAvailable) return null;
    try {
      return FirebaseAuth.instance;
    } catch (_) {
      return null;
    }
  }

  static Stream<User?> get authStateChanges =>
      _auth?.authStateChanges() ?? const Stream<User?>.empty();

  static User? get currentFirebaseUser => _auth?.currentUser;
  static GoogleSignInAccount? get currentGoogleUser =>
      _googleSignIn.currentUser;

  /// Signs in with minimal scopes (`email`, `profile`). Returns `null` if the
  /// user cancelled the sign-in flow.
  static Future<UserCredential?> signIn() async {
    final googleUser = await AppSecurity.runExternalFlow(
      () => _googleSignIn.signIn(),
    );
    if (googleUser == null) return null;

    final auth = _auth;
    if (auth == null) {
      throw const ValidationFailure('خدمة Firebase غير مهيأة على هذا الجهاز.');
    }

    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    return auth.signInWithCredential(credential);
  }

  static Future<void> signOut() async {
    _grantedScopesByAccount.clear();
    try {
      await _googleSignIn.signOut();
    } catch (e, st) {
      reportError('GoogleAccountService.signOut', e, st);
    }
    final auth = _auth;
    if (auth != null) {
      await auth.signOut();
    }
  }

  /// Ensures the user is signed in and has granted [scopes] incrementally.
  static Future<Map<String, String>> ensureAuthorizedHeaders(
    List<String> scopes,
  ) async {
    var user = _googleSignIn.currentUser;
    user ??= await _googleSignIn.signInSilently();
    user ??= await AppSecurity.runExternalFlow(() => _googleSignIn.signIn());
    if (user == null) {
      throw const ValidationFailure('تم إلغاء تسجيل الدخول بحساب Google.');
    }

    final fbEmail = currentFirebaseUser?.email?.toLowerCase();
    if (fbEmail != null &&
        fbEmail.isNotEmpty &&
        user.email.toLowerCase() != fbEmail) {
      throw const ValidationFailure(
        'حساب Google المختار لا يطابق الحساب المسجّل به في التطبيق. أعد تسجيل الدخول بنفس الحساب.',
      );
    }

    if (scopes.isNotEmpty) {
      final cached = _grantedScopesByAccount.putIfAbsent(user.id, () => {});
      final missing = scopes.where((s) => !cached.contains(s)).toList();
      if (missing.isNotEmpty) {
        final granted = await AppSecurity.runExternalFlow(
          () => _googleSignIn.requestScopes(missing),
        );
        if (!granted) {
          throw const ValidationFailure(
            'لم يتم منح الصلاحية المطلوبة من حساب Google.',
          );
        }
        cached.addAll(missing);
      }
    }

    return user.authHeaders;
  }

  /// Executes an authenticated HTTP request with automatic 401 token refresh.
  static Future<({int statusCode, String body})> authorizedRequest({
    required String method,
    required Uri uri,
    required List<String> scopes,
    Map<String, String>? extraHeaders,
    List<int>? bodyBytes,
  }) async {
    var headers = await ensureAuthorizedHeaders(scopes);
    var result = await _sendHttp(
      method: method,
      uri: uri,
      headers: {...headers, ...?extraHeaders},
      bodyBytes: bodyBytes,
    );

    if (result.statusCode == 401) {
      var user = _googleSignIn.currentUser;
      if (user != null) {
        await user.clearAuthCache();
        user = await _googleSignIn.signInSilently(reAuthenticate: true) ?? user;
        headers = await user.authHeaders;
        result = await _sendHttp(
          method: method,
          uri: uri,
          headers: {...headers, ...?extraHeaders},
          bodyBytes: bodyBytes,
        );
      }
    }
    return result;
  }

  static Future<({int statusCode, String body})> _sendHttp({
    required String method,
    required Uri uri,
    required Map<String, String> headers,
    List<int>? bodyBytes,
  }) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    try {
      final req = await client.openUrl(method, uri);
      headers.forEach(req.headers.set);
      if (bodyBytes != null) {
        req.contentLength = bodyBytes.length;
        req.add(bodyBytes);
      }
      final resp = await req.close().timeout(const Duration(seconds: 25));
      final body = await resp.transform(utf8.decoder).join();
      return (statusCode: resp.statusCode, body: body);
    } finally {
      client.close(force: true);
    }
  }
}
