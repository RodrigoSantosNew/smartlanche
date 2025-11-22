import 'package:flutter/material.dart';
import 'telas/tela_inicial.dart';

void main() {
  runApp(const SmartLancheApp());
}

class SmartLancheApp extends StatelessWidget {
  const SmartLancheApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartLanche',
      home: const TelaInicial(),
      debugShowCheckedModeBanner: false,
    );
  }
}
