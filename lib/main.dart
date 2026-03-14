import 'package:pixel_snap/cupertino.dart';
import 'package:flutter/services.dart';
import 'core/theme.dart';
import 'screens/splash/splash_screen.dart';

// =============================================================================
// VOYAGER — main.dart
// Entry point only. App shell. All screens are in lib/screens/.
// =============================================================================

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0x00000000),
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then(
        (_) => runApp(const VoyagerApp()),
  );
}

class VoyagerApp extends StatelessWidget {
  const VoyagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Voyager',
      theme: kAppTheme,
      home: const SplashScreen(),
    );
  }
}