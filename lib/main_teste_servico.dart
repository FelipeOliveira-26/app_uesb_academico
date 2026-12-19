import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'firebase_options.dart';
import 'models/aluno.dart';
import 'services/database_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(TesteServico(resultado: executarTeste()));
}

Future<List<String>> executarTeste() async {
  final log = <String>[];
  final db = DatabaseService();
  log.add('Singleton (mesma instancia): ${identical(db, DatabaseService())}');

  // Matricula diferente a cada execucao, para a primeira gravacao nao colidir.
  final matricula = 1000 + DateTime.now().millisecondsSinceEpoch % 9000;
  final maria = Aluno(
    nome: 'Maria',
    id: matricula,
    anoLetivo: DateTime.now().year,
    nota1: 8.0,
    nota2: 6.0,
  );
  log.add('1) Aluno criado: ${maria.nome}, matricula ${maria.id}');

  await db.salvarAluno(maria);
  log.add('2) salvarAluno: gravado com sucesso');

  final lista = await db.listarAlunos();
  log.add('3) listarAlunos: ${lista.length} aluno(s) na colecao');
  log.add('4) Aluno cadastrado aparece na lista: ${lista.any((a) => a.id == matricula)}');

  try {
    await db.salvarAluno(maria);
    log.add('5) ERRO: a matricula duplicada foi aceita');
  } catch (e) {
    log.add('5) Duplicidade bloqueada: $e');
  }
  return log;
}

class TesteServico extends StatelessWidget {
  const TesteServico({super.key, required this.resultado});

  final Future<List<String>> resultado;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Teste da camada de servico (Marco 2.2)')),
        body: FutureBuilder<List<String>>(
          future: resultado,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Erro: ${snap.error}'),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final linha in snap.data!)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(linha),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}