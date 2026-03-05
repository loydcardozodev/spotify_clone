import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:spotify_clone/config/app_config.dart';
import 'package:spotify_clone/data/repository/auth/auth_repository.dart';
import 'package:spotify_clone/data/repository/auth/auth_repository_firebase.dart';
import 'package:spotify_clone/data/services/firebase_auth_service.dart';
import 'package:spotify_clone/ui/login/viewmodel/login_viewmodel.dart';
import 'package:spotify_clone/ui/signup/viewmodel/signup_viewmodel.dart';

List<SingleChildWidget> buildProviders(AppConfig config) {
  return [
    Provider<AppConfig>.value(value: config),

    Provider<FirebaseAuthService>(create: (_) => FirebaseAuthService()),

    ProxyProvider<FirebaseAuthService, AuthRepository>(
      update: (_, authService, __) => switch (config.flavor) {
        AppFlavor.firebase || AppFlavor.production || AppFlavor.staging =>
          AuthRepositoryFirebase(firebaseAuthService: authService),
        AppFlavor.development => AuthRepositoryFirebase(
          firebaseAuthService: authService,
          // TODO: swap with LocalAuthRepository once implemented
        ),
      },
    ),

    // ChangeNotifierProxyProvider<AuthRepository, LoginViewmodel>(
    //   create: (context) =>
    //       LoginViewmodel(repository: context.read<AuthRepository>()),
    //   update: (_, repo, previous) => previous!..updateRepository(repo),
    // ),
    //
    // ChangeNotifierProxyProvider<AuthRepository, SignupViewmodel>(
    //   create: (context) =>
    //       SignupViewmodel(repository: context.read<AuthRepository>()),
    //   update: (_, repo, previous) => previous!..updateRepository(repo),
    // ),
  ];
}
