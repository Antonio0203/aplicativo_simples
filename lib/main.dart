import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Idade até 100 anos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const IdadeScreen(),
    );
  }
}

class IdadeScreen extends StatefulWidget {
  const IdadeScreen({super.key});

  @override
  State<IdadeScreen> createState() => _IdadeScreenState();
}

class _IdadeScreenState extends State<IdadeScreen> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _idadeController = TextEditingController();

  String _mensagem = '';

  void _calcularIdade() {
    final nome = _nomeController.text.trim();
    final idadeTexto = _idadeController.text.trim();

    if (nome.isEmpty || idadeTexto.isEmpty) {
      setState(() {
        _mensagem = 'Por favor, preencha todos os campos!';
      });
      return;
    }

    final idade = int.tryParse(idadeTexto);
    if (idade == null || idade < 0 || idade > 120) {
      setState(() {
        _mensagem = 'Digite uma idade válida.';
      });
      return;
    }

    final anosFaltando = 100 - idade;
    setState(() {
      if (anosFaltando > 0) {
        _mensagem = '$nome, faltam $anosFaltando anos para você completar 100 anos!';
      } else {
        _mensagem = 'Parabéns, $nome! Você já tem 100 anos ou mais! 🎉';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quantos anos até 100?'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Digite seu nome',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _idadeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Digite sua idade',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calcularIdade,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Calcular'),
            ),
            const SizedBox(height: 30),
            Text(
              _mensagem,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
