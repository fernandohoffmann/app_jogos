import 'package:flutter_test/flutter_test.dart';
import 'package:game_backlog/models/game_item.dart';

void main() {
  test('toJson/fromJson preserva titulo e status', () {
    final original = GameItem(title: 'Hollow Knight', status: GameStatus.playing);
    final copia = GameItem.fromJson(original.toJson());
    expect(copia.title, 'Hollow Knight');
    expect(copia.status, GameStatus.playing);
  });

  test('status padrao e Quero jogar', () {
    expect(GameItem(title: 'Celeste').status, GameStatus.wantToPlay);
  });
}
