import 'game_item.dart';

/// Regra do backlog: valida o título de um novo jogo.
/// Retorna a mensagem de erro, ou null quando o título é válido.
String? validateNewTitle(List<GameItem> games, String rawTitle) {
  final title = rawTitle.trim();
  if (title.isEmpty) return 'Informe o título do jogo.';

  final exists = games.any(
    (g) => g.title.trim().toLowerCase() == title.toLowerCase(),
  );
  if (exists) return 'Esse jogo já está no backlog.';

  return null;
}
