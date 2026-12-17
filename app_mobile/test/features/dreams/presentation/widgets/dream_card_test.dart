import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/features/dreams/domain/entities/dream_entity.dart';
import 'package:nexus_mobile/features/dreams/presentation/widgets/dream_card.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  final dream = DreamEntity(
    id: 'd1',
    title: 'Ciudad flotante',
    description: 'Una historia escrita entre todos',
    creatorId: 'u1',
    creatorName: 'ana',
    maxContributions: 10,
    currentContributions: 5,
    status: DreamStatus.active,
    createdAt: DateTime(2026, 12, 1),
  );

  testWidgets('muestra el título y el progreso', (tester) async {
    await tester.pumpApp(SizedBox(width: 220, height: 320, child: DreamCard(dream: dream, onTap: () {})));

    expect(find.text('Ciudad flotante'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    final bar = tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator));
    expect(bar.value, closeTo(0.5, 0.001));
  });

  testWidgets('llama a onTap al tocarla', (tester) async {
    var tapped = false;
    await tester.pumpApp(SizedBox(width: 220, height: 320, child: DreamCard(dream: dream, onTap: () => tapped = true)));
    await tester.tap(find.byType(DreamCard));
    expect(tapped, isTrue);
  });
}
