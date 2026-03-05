import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'package:spotify_clone/config/app_config.dart';
import 'package:spotify_clone/config/dependencies.dart';
import 'package:spotify_clone/firebase_options.dart';
import 'package:spotify_clone/main.dart';

Future<void> bootstrap(AppConfig config) async {
  Logger.root.level = config.logLevel;
  Logger.root.onRecord.listen((record) {
    debugPrint(
      '[${record.level.name}] ${record.loggerName}: ${record.message}',
    );
  });

  WidgetsFlutterBinding.ensureInitialized();

  if (config.flavor == AppFlavor.firebase) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    MultiProvider(
      providers: buildProviders(config),
      child: MainApp(config: config),
    ),
  );
}
