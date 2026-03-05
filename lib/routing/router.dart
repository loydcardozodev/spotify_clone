import 'package:go_router/go_router.dart';
import 'package:spotify_clone/routing/routes.dart';
import 'package:spotify_clone/ui/signup/createaccount/createpassword.dart';
import 'package:spotify_clone/ui/splash/splash.dart';

GoRouter router = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(
      path: Routes.createPassword,
      builder: (context, state) => Createpassword(),
    ),
    GoRoute(path: Routes.splash, builder: (context, state) => const Splash()),
  ],
);
