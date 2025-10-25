import 'package:flutter/material.dart';
import 'package:flutter_dev/config/router/routes.dart';
import 'package:go_router/go_router.dart';
// Screens
import 'package:flutter_dev/modules/home/presentation/screens/screens.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        final location = state.uri.path;
        final index = _locationToIndex(location);
        return _ShellScaffold(currentIndex: index, child: child);
      },
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/favorites',
          builder: (context, state) => const SearchScreen(),
        ),
      ],
    ),
  ],
);

int _locationToIndex(String location) {
  if (location.startsWith('/favorites')) return 1;
  return 0;
}

class _ShellScaffold extends StatelessWidget {
  final int currentIndex;
  final Widget child;

  const _ShellScaffold({required this.currentIndex, required this.child});

  void _onTap(BuildContext context, String route) {
    context.go(route);
  }


  @override
  Widget build(BuildContext context) {
    final route = AppRoutes();
    return Scaffold(
      body: child,
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(),
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.12),
              offset: Offset(0, -1),
              blurRadius: 3,
            ),
          ],
        ),
        child: SizedBox(
          height: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(onPressed: () { _onTap(context, route.home); }, icon: const Icon(Icons.list)),
              IconButton(onPressed: () { _onTap(context, route.favorites); }, icon: const Icon(Icons.grade)),
            ],  
          ),
        ),
      ),
    );
  }
}
