// integration_test/test.dart

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tpc3/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Cenário: Tirar foto a um animal e guardar na coleção',
    (WidgetTester tester) async {
      // DADO que o utilizador abre a app e está no menu inicial
      await tester.pumpWidget(const AnimalApp());
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('btn_camera')), findsOneWidget);

      // QUANDO clica no botão da câmara
      await tester.tap(find.byKey(const Key('btn_camera')));
      await tester.pumpAndSettle();

      // ENTÃO a app mostra a foto capturada (simulada)
      expect(find.byKey(const Key('foto_animal')), findsOneWidget);

      // E mostra o nome do animal identificado
      expect(find.byKey(const Key('nome_animal')), findsOneWidget);
      expect(find.text('Gato Doméstico'), findsOneWidget);

      // E mostra os detalhes do animal
      expect(find.byKey(const Key('detalhes_animal')), findsOneWidget);

      // E tem o botão para adicionar à coleção
      expect(find.byKey(const Key('btn_adicionar')), findsOneWidget);

      // QUANDO clica em "Adicionar à Coleção"
      await tester.tap(find.byKey(const Key('btn_adicionar')));
      await tester.pumpAndSettle();

      // ENTÃO o botão muda para "Adicionado ✓"
      expect(find.text('Adicionado ✓'), findsOneWidget);
    },
  );
}
