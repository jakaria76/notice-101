import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/presentation/screens/notices_screen.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const notices = '/';
}

/// One route today. Notices open in place, so there is deliberately no
/// `/notices/:id` detail route.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => GoRouter(
  initialLocation: AppRoutes.notices,
  routes: [
    GoRoute(path: AppRoutes.notices, builder: (_, _) => const NoticesScreen()),
  ],
);
