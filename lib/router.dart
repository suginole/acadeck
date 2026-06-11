import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'screens/home/home_screen.dart';
import 'screens/room/room_screen.dart';
import 'screens/room/upload_screen.dart';
import 'screens/admin/admin_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/rooms/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return RoomScreen(roomId: id);
        },
      ),
      GoRoute(
        path: '/rooms/:id/upload',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return UploadScreen(roomId: id);
        },
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminScreen(),
      ),
    ],
  );
});