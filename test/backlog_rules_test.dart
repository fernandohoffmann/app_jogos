import 'package:flutter_test/flutter_test.dart';
import 'package:game_backlog/models/backlog_rules.dart';
import 'package:game_backlog/models/game_item.dart';

void main() {
  final games = [GameItem(title: 'Celeste')];

  test('recusa titulo duplicado ignorando maiusculas e espacos', () {
    expect(validateNewTitle(games, 'Celeste'), isNotNull);
    expect(
      validateNewTitle(games, '  celeste '),
      'Esse jogo já está no backlog.',
    );
  });

  test('recusa titulo vazio', () {
    expect(validateNewTitle(games, '   '), 'Informe o título do jogo.');
  });

  test('aceita titulo novo', () {
    expect(validateNewTitle(games, 'Hades'), isNull);
  });
}
