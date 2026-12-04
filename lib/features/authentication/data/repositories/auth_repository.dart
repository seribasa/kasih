import 'dart:developer';
import 'dart:io';
import 'package:kasih/core/utils/oauth_redirect.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import '../models/user_profile.dart';

@Injectable()
class AuthRepository {
  final SharedPreferences sharedPreferences;
  final SupabaseClient supabaseClient;

  static const String _tableName = 'profiles';

  AuthRepository(this.sharedPreferences, this.supabaseClient);

  Future<AuthResponse> logInWithEmailAndPassword({
    required String email,
    required String password,
  }) {
    return supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> forgetEmailPassword({required String email}) {
    return supabaseClient.auth.resetPasswordForEmail(email);
  }

  Future<void> signInWithPhone({required String phone}) async {
    await supabaseClient.auth.signInWithOtp(phone: phone);
  }

  Future<AuthResponse> verifyPhoneOtp({
    required String phone,
    required String token,
  }) async {
    return await supabaseClient.auth.verifyOTP(
      phone: phone,
      token: token,
      type: OtpType.sms,
    );
  }

  Future<void> resendPhoneOtp({required String phone}) async {
    await supabaseClient.auth.resend(phone: phone, type: OtpType.sms);
  }

  Future<AuthResponse> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await supabaseClient.auth.signUp(email: email, password: password);
  }

  Future<void> insertUserToDatabase({required UserProfile user}) async {
    try {
      if (supabaseClient.auth.currentUser == null) {
        throw Exception('User not authenticated');
      }
      if (user.email != null && user.email!.isNotEmpty) {
        await supabaseClient.auth.updateUser(UserAttributes(email: user.email));
      }
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }
      final userResult = user.toSeribaseMap();
      return await supabaseClient
          .from(_tableName)
          .update(userResult)
          .eq('user_id', userId);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<void> signOut() async {
    return await supabaseClient.auth.signOut();
  }

  Future<bool> isSignedIn() async {
    final currentUser = await supabaseClient.auth.currentUser;
    return currentUser != null;
  }

  Future<UserProfile?> getUser() async {
    final user = await supabaseClient.auth.currentUser;
    if (user == null) return null;
    final userExpand = await supabaseClient
        .from(_tableName)
        .select()
        .eq('user_id', user.id);
    if (userExpand.isNotEmpty) {
      final userResult = UserProfile.fromSeribase(userExpand.first);
      return userResult.copyWith(
        uid: userResult.uid ?? user.id,
        email: user.email,
        verified: user.emailConfirmedAt != null,
      );
    } else {
      return null;
    }
  }

  Future<String> uploadImage(File file) async {
    try {
      final id = supabaseClient.auth.currentUser?.id;
      if (id == null) {
        throw Exception('User not authenticated');
      }
      await supabaseClient.storage
          .from('avatars')
          .upload(
            id,
            file,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
            retryAttempts: 3,
          );
      final fullPath = supabaseClient.storage.from('avatars').getPublicUrl(id);
      await CachedNetworkImage.evictFromCache(fullPath);
      return fullPath;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateUserAvatar(String url) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not found');
      }
      await supabaseClient
          .from(_tableName)
          .update({'avatar_url': url})
          .eq('user_id', userId);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<void> verifyEmail() async {
    try {
      await supabaseClient.auth.resend(
        type: OtpType.signup,
        email: supabaseClient.auth.currentUser?.email,
      );
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<bool> destroyPasscode() async {
    return sharedPreferences.remove('passCode');
  }

  Future<bool> logInWithSeribaseOauth() async {
    return await supabaseClient.auth.signInWithOAuth(
      supabase.OAuthProvider.keycloak,
      scopes: 'openid',
      redirectTo:
          kIsWeb
              ? null
              : oauthRedirectUrl(
                dotenv.isInitialized ? dotenv.env['AUTH_REDIRECT_URL'] : null,
              ),
      authScreenLaunchMode:
          kIsWeb ? LaunchMode.platformDefault : LaunchMode.externalApplication,
    );
  }
}
