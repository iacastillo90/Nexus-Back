import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/features/ai/data/ai_datasource.dart';
import 'package:nexus_mobile/features/ai/presentation/social_graph_screen.dart';
import 'package:nexus_mobile/features/chat/presentation/widgets/reply_assist.dart';

import '../../helpers/pump_app.dart';

class _FakeAi extends AiDataSource {
  _FakeAi() : super(Dio());
  int smartCalls = 0;

  @override
  Future<List<String>> smartReplies(String message) async {
    smartCalls++;
    return ['Dale', 'Mañana te aviso'];
  }

  @override
  Future<String> autoReply({required String senderId, required String message}) async => 'Hola, sí puedo';
}

void main() {
  test('reads an Echo prediction and clamps missing fields', () {
    final p = EchoPrediction.fromJson({'estimatedLikes': 12, 'sentiment': 'positive', 'advice': 'Publícalo'});
    expect(p.estimatedLikes, 12);
    expect(p.estimatedComments, 0);
    expect(p.basedOn, 0);
    expect(toneLabel(p.sentiment), 'Positivo');
    expect(toneLabel('mixed'), 'Mixto');
  });

  test('reads a graph with metadata and levels', () {
    final g = SocialGraph.fromJson({
      'nodes': [
        {'id': 'a', 'label': 'ana', 'level': 0, 'metadata': {'followers': 3, 'influence': 0.4, 'community': 1}},
        {'id': 'b', 'label': 'beto', 'level': 1, 'metadata': {}},
      ],
      'edges': [
        {'source': 'b', 'target': 'a', 'type': 'follow'},
      ],
    });
    expect(g.nodes.first.followers, 3);
    expect(g.nodes.first.community, 1);
    expect(g.nodes.last.level, 1);
    expect(g.edges.single.target, 'a');

    final pos = NetworkPainter.layout(g, const Size(200, 200));
    expect(pos.keys, containsAll(['a', 'b']));
    for (final p in pos.values) {
      expect(p.dx, inInclusiveRange(0, 200));
      expect(p.dy, inInclusiveRange(0, 200));
    }
  });

  testWidgets('reply assist only fills the box, it never sends', (tester) async {
    final ai = _FakeAi();
    String? picked;
    await tester.pumpApp(
      ReplyAssist(senderId: 'u2', message: '¿Vienes el sábado?', onPick: (t) => picked = t),
      overrides: [aiDataSourceProvider.overrideWithValue(ai)],
    );
    await tester.tap(find.text('Sugerir respuestas'));
    await tester.pumpAndSettle();
    expect(ai.smartCalls, 1);
    await tester.tap(find.text('Dale'));
    expect(picked, 'Dale');

    await tester.tap(find.text('Echo: con tu estilo'));
    await tester.pumpAndSettle();
    expect(picked, 'Hola, sí puedo');
  });
}
