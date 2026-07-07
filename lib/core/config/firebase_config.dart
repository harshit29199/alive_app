import '../../firebase_options.dart';

class FirebaseConfig {
  const FirebaseConfig._();

  static bool get isConfigured {
    final options = DefaultFirebaseOptions.currentPlatform;
    return !options.apiKey.startsWith('YOUR_') &&
        !options.appId.startsWith('YOUR_') &&
        !options.projectId.startsWith('YOUR_');
  }
}
