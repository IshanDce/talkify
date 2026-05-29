import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class FcmService {
  static String? _token;

  /// Returns the cached token or fetches a fresh one from Firebase.
  static Future<String?> getToken() async {
    if (_token != null) return _token;
    try {
      final messaging = FirebaseMessaging.instance;
      _token = await messaging.getToken();
      print('[FCM] Token obtained: ${_token?.substring(0, 12)}...');
      return _token;
    } catch (e) {
      print('[FCM] Failed to get token: $e');
      return null;
    }
  }

  /// Request notification permissions (iOS requires this, Android 13+ too).
  static Future<void> requestPermission() async {
    final messaging = FirebaseMessaging.instance;
    final settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print('[FCM] Permission status: ${settings.authorizationStatus}');
  }

  /// Listen for token refreshes (e.g. app reinstall, security events).
  static void listenForTokenRefresh(void Function(String token) onNewToken) {
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      _token = newToken;
      print('[FCM] Token refreshed: ${newToken.substring(0, 12)}...');
      onNewToken(newToken);
    });
  }

  /// Listen for incoming messages while the app is in the foreground.
  static void listenForForegroundMessages(
    void Function(RemoteMessage message) onMessage,
  ) {
    FirebaseMessaging.onMessage.listen(onMessage);
  }

  /// Handle a message that opened the app from a terminated state.
  static Future<RemoteMessage?> getInitialMessage() async {
    return FirebaseMessaging.instance.getInitialMessage();
  }

  /// Handle a message that opened the app from background.
  static void listenForMessageOpenedApp(
    void Function(RemoteMessage message) onMessageOpened,
  ) {
    FirebaseMessaging.onMessageOpenedApp.listen(onMessageOpened);
  }
}