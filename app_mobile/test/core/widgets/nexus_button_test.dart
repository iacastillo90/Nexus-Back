import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/core/widgets/nexus_button.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('NexusButton', () {
    testWidgets('muestra el texto', (tester) async {
      await tester.pumpApp(NexusButton(text: 'Entrar', onPressed: () {}));
      expect(find.text('Entrar'), findsOneWidget);
    });

    testWidgets('muestra un indicador mientras carga', (tester) async {
      await tester.pumpApp(NexusButton(text: 'Entrar', onPressed: () {}, isLoading: true));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('llama a onPressed al tocarlo', (tester) async {
      var pressed = false;
      await tester.pumpApp(NexusButton(text: 'Entrar', onPressed: () => pressed = true));
      await tester.tap(find.byType(NexusButton));
      expect(pressed, isTrue);
    });

    testWidgets('no responde mientras carga', (tester) async {
      var pressed = false;
      await tester.pumpApp(
        NexusButton(text: 'Entrar', onPressed: () => pressed = true, isLoading: true),
      );
      await tester.tap(find.byType(NexusButton));
      expect(pressed, isFalse);
    });
  });
}
