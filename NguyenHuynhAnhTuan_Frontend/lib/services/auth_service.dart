import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

const String _baseUrl = 'http://10.195.119.72:9090';

class AuthService {
  static Map<String, dynamic>? currentUser;

  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  static Future<bool> checkSocialAccountExists({
    required String provider,
    required String email,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/check-social'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'provider': provider,
          'email': email,
        }),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body['exists'] == true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> checkEmailExists(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/check-email'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
        }),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body['exists'] == true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  static Future<Map<String, dynamic>?> resetPassword(String email, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/reset-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': newPassword,
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  static Future<Map<String, dynamic>?> getGoogleAccount() async {
    try {
      await _googleSignIn.signOut();

      final GoogleSignInAccount? account =
          await _googleSignIn.signIn();

      if (account == null) return null;

      return {
        'provider': 'google',
        'providerId': account.id,
        'name': account.displayName ?? '',
        'email': account.email,
        'avatarUrl': account.photoUrl ?? '',
      };
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getFacebookAccount() async {
    try {
      await FacebookAuth.instance.logOut();
      final result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
        loginBehavior: LoginBehavior.webOnly,
      );

      if (result.status != LoginStatus.success) return null;

      final data = await FacebookAuth.instance.getUserData(
        fields: 'id,name,email,picture.width(200)',
      );

      return {
        'provider': 'facebook',
        'providerId': data['id'],
        'name': data['name'] ?? '',
        'email': data['email'] ?? '',
        'avatarUrl': data['picture']?['data']?['url'] ?? '',
      };
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>?> signInWithGoogle() async {
    try {
      await _googleSignIn.signOut();

      final GoogleSignInAccount? account =
          await _googleSignIn.signIn();

      if (account == null) {
        return {
          'success': false,
          'message': 'Người dùng huỷ đăng nhập',
        };
      }

      final result = await _sendToServer(
        provider: 'google',
        providerId: account.id,
        name: account.displayName ?? '',
        email: account.email,
        avatarUrl: account.photoUrl ?? '',
      );

      if (result != null && result['success'] == true) {
        result['displayName'] = account.displayName ?? '';
      }

      return result;
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  static Future<Map<String, dynamic>?> signInWithFacebook() async {
    try {
      await FacebookAuth.instance.logOut();
      final result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
        loginBehavior: LoginBehavior.webOnly,
      );

      if (result.status != LoginStatus.success) {
        return {
          'success': false,
          'message': 'Đăng nhập thất bại',
        };
      }

      final data = await FacebookAuth.instance.getUserData(
        fields: 'id,name,email,picture.width(200)',
      );

      final responseResult = await _sendToServer(
        provider: 'facebook',
        providerId: data['id'],
        name: data['name'] ?? '',
        email: data['email'] ?? '',
        avatarUrl: data['picture']?['data']?['url'] ?? '',
      );

      if (responseResult != null &&
          responseResult['success'] == true) {
        responseResult['displayName'] = data['name'] ?? '';
      }

      return responseResult;
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  static Future<Map<String, dynamic>?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  static Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final body = jsonDecode(response.body);
      if (response.statusCode == 200 && body['success'] == true) {
        currentUser = body['user'];
      }
      return body;
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  static Future<Map<String, dynamic>?> loginSocial({
    required String provider,
    required String providerId,
    required String name,
    required String email,
    required String avatarUrl,
  }) async {
    return await _sendToServer(
      provider: provider,
      providerId: providerId,
      name: name,
      email: email,
      avatarUrl: avatarUrl,
    );
  }

  static Future<Map<String, dynamic>?> _sendToServer({
    required String provider,
    required String providerId,
    required String name,
    required String email,
    required String avatarUrl,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/social'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'provider': provider,
          'provider_id': providerId,
          'name': name,
          'email': email,
          'avatar_url': avatarUrl,
        }),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        currentUser = body['user'];
        return {
          'success': true,
          'user': body['user'],
        };
      }

      return {
        'success': false,
        'message': body is Map<String, dynamic>
            ? body['message'] ?? 'Đăng nhập thất bại'
            : 'Đăng nhập thất bại',
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }
}

