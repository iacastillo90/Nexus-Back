import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_mobile/app/theme/nexus_theme.dart';
import 'package:nexus_mobile/features/home/presentation/screens/explore_screen.dart';

void main() {
  testWidgets('cada sección abre su ruta', (tester) async {
    final router = GoRouter(
      initialLocation: '/explore',
      routes: [
        GoRoute(path: '/explore', builder: (_, _) => const ExploreScreen()),
        GoRoute(
          path: '/dreams',
          builder: (_, _) => const Scaffold(body: Text('pantalla de sueños')),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(theme: NexusTheme.darkTheme, routerConfig: router),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cerca de ti'), findsOneWidget);
    expect(find.text('Sueños'), findsOneWidget);

    await tester.tap(find.text('Sueños'));
    await tester.pumpAndSettle();
    expect(find.text('pantalla de sueños'), findsOneWidget);
  });
}
