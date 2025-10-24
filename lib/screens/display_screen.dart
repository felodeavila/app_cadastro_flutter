import 'package:flutter/material.dart';
import '../models/usuario_model.dart';
import '../widgets/custom_info_card.dart';

class DisplayScreen extends StatelessWidget {
  const DisplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final usuario = ModalRoute.of(context)!.settings.arguments as Usuario;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dados Informados'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomInfoCard(title: 'Nome', value: usuario.nome),
            CustomInfoCard(title: 'E-mail', value: usuario.email),
            CustomInfoCard(title: 'Telefone', value: usuario.telefone),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[600],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Voltar', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}