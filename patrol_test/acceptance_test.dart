// integration_test/test.dart

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:tpc3/main.dart';

void main() {
  patrolTest('Cenário: Tirar foto a um animal e guardar na coleção', ($) async {
    // DADO que o utilizador abre a app e está no menu inicial
    await $.pumpWidgetAndSettle(const AnimalApp());
    expect($(Key('btn_camera')), findsOneWidget);

    // QUANDO clica no botão da câmara
    await $(Key('btn_camera')).tap();
    await $.pumpAndSettle();

    // ENTÃO a app mostra a foto capturada (simulada)
    expect($(Key('foto_animal')), findsOneWidget);

    // E mostra o nome do animal identificado
    expect($(Key('nome_animal')), findsOneWidget);
    expect(find.text('Gato Doméstico'), findsOneWidget);

    // E mostra os detalhes do animal
    expect($(Key('detalhes_animal')), findsOneWidget);

    // E tem o botão para adicionar à coleção
    expect($(Key('btn_adicionar')), findsOneWidget);

    // QUANDO clica em "Adicionar à Coleção"
    await $(Key('btn_adicionar')).tap();
    await $.pumpAndSettle();

    // ENTÃO o botão muda para "Adicionado ✓"
    expect(find.text('Adicionado ✓'), findsOneWidget);
  });
}
