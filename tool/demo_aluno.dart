import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  // 1) Criação do objeto
  final maria = Aluno(
    nome: 'Maria',
    id: 1234,
    anoLetivo: DateTime.now().year,
    nota1: 8.0,
    nota2: 6.0,
  );
  print('1) Objeto criado: ${maria.nome}, matricula ${maria.id}, ano ${maria.ano}');

  // 2) Média
  print('2) Media: ${maria.media}');

  // 3) Conversão para Map
  final mapa = maria.toMap();
  print('3) toMap: $mapa');

  // 4) Reconstrução a partir do Map
  final reconstruida = Aluno.fromMap(mapa);
  print('4) fromMap: ${reconstruida.nome}, ${reconstruida.id}, media ${reconstruida.media}');

  // 5) Matrícula inválida
  try {
    Aluno(nome: 'Joao', id: -1, anoLetivo: DateTime.now().year);
  } on ArgumentError catch (e) {
    print('5a) Matricula invalida: ${e.message}');
  }

  // 6) Ano letivo fora do intervalo
  try {
    Aluno(nome: 'Ana', id: 2, anoLetivo: 2010);
  } on ArgumentError catch (e) {
    print('5b) Ano invalido: ${e.message}');
  }
}