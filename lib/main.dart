import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:spotify_clone/config/app_config.dart';
import 'package:spotify_clone/firebase_options.dart';
import 'package:spotify_clone/routing/router.dart';
import 'package:spotify_clone/ui/splash/splash.dart';
import 'package:spotify_clone/flavours/main_development.dart' as dev;

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   runApp(const MainApp());
// }

void main() => dev.main();

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      // localizationsDelegates: const [
      //   GlobalWidgetsLocalizations.delegate,
      //   GlobalMaterialLocalizations.delegate,
      //   AppLocalizationDelegate(),
      // ],
      // supportedLocales: AppLocalization.supportedLocales,
      // scrollBehavior: AppCustomScrollBehavior(),
      // theme: AppTheme.lightTheme,
      // darkTheme: AppTheme.darkTheme,
      // themeMode: ThemeMode.system,
      theme: ThemeData.dark(),
      routerConfig: router,
    );
  }
}
