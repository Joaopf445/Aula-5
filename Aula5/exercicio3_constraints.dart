// Exercício 3 — Restrições de Layout (Flutter Layout Constraints)
//
// Implementa os exemplos da documentação oficial:
// https://docs.flutter.dev/ui/layout/constraints
//
// Conceito central: "Constraints go down. Sizes go up. Parent sets position."
// O pai passa restrições (min/max width & height) para o filho.
// O filho decide seu próprio tamanho dentro dessas restrições.
// O pai posiciona o filho.

import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercício 3 - Constraints',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const ConstraintsScreen(),
    );
  }
}

class ConstraintsScreen extends StatelessWidget {
  const ConstraintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercício 3 — Constraints de Layout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _SectionTitle('1. Container sem restrição explícita'),
          _Example1(),
          _SectionTitle('2. Container com largura definida'),
          _Example2(),
          _SectionTitle('3. Filho menor que o pai (alinhamento)'),
          _Example3(),
          _SectionTitle('4. Row com filhos Expanded'),
          _Example4(),
          _SectionTitle('5. UnconstrainedBox — filho define seu tamanho'),
          _Example5(),
          _SectionTitle('6. OverflowBox — filho pode extrapolar'),
          _Example6(),
          _SectionTitle('7. FittedBox — ajusta filho ao espaço disponível'),
          _Example7(),
          _SectionTitle('8. ConstrainedBox — adiciona restrições extras'),
          _Example8(),
          _SectionTitle('9. IntrinsicWidth / IntrinsicHeight'),
          _Example9(),
          _SectionTitle('10. LayoutBuilder — acessa as constraints do pai'),
          _Example10(),
        ],
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 6),
      child: Text(text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.indigo)),
    );
  }
}

Widget _box(Color color, {double? w, double? h, String label = ''}) {
  return Container(
    width: w,
    height: h ?? 60,
    color: color,
    alignment: Alignment.center,
    child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 11)),
  );
}

// ─── Exemplos ─────────────────────────────────────────────────────────────────

// 1. Container sem width/height ocupa o máximo que o pai permitir na horizontal
class _Example1 extends StatelessWidget {
  const _Example1();
  @override
  Widget build(BuildContext context) => _box(Colors.red, label: 'sem width → ocupa 100% da largura');
}

// 2. Container com width fixa — respeita a restrição imposta
class _Example2 extends StatelessWidget {
  const _Example2();
  @override
  Widget build(BuildContext context) =>
      _box(Colors.orange, w: 150, label: 'width: 150');
}

// 3. Align: posiciona filho menor dentro do pai
class _Example3 extends StatelessWidget {
  const _Example3();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellow[100],
      height: 80,
      child: Align(
        alignment: Alignment.centerRight,
        child: _box(Colors.green, w: 100, h: 50, label: 'alinhado à direita'),
      ),
    );
  }
}

// 4. Row + Expanded divide o espaço horizontal igualmente
class _Example4 extends StatelessWidget {
  const _Example4();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _box(Colors.blue, label: 'Expanded 1')),
        const SizedBox(width: 4),
        Expanded(child: _box(Colors.blueAccent, label: 'Expanded 2')),
        const SizedBox(width: 4),
        Expanded(child: _box(Colors.lightBlue, label: 'Expanded 3')),
      ],
    );
  }
}

// 5. UnconstrainedBox: o filho recebe constraints infinitas e decide seu tamanho
class _Example5 extends StatelessWidget {
  const _Example5();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.purple[50],
      height: 80,
      child: UnconstrainedBox(
        child: _box(Colors.purple, w: 500, label: '500 px — pode exceder a tela'),
      ),
    );
  }
}

// 6. OverflowBox: permite que o filho ultrapasse os limites do pai visualmente
class _Example6 extends StatelessWidget {
  const _Example6();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.teal[50],
      height: 80,
      child: OverflowBox(
        maxWidth: double.infinity,
        child: _box(Colors.teal, w: 300, label: 'OverflowBox 300px'),
      ),
    );
  }
}

// 7. FittedBox: redimensiona/reposiciona o filho para caber no espaço
class _Example7 extends StatelessWidget {
  const _Example7();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amber[50],
      height: 80,
      child: FittedBox(
        child: Text('TEXTO MUITO GRANDE QUE SERÁ REDIMENSIONADO',
            style: const TextStyle(fontSize: 40, color: Colors.amber)),
      ),
    );
  }
}

// 8. ConstrainedBox: adiciona restrições mínimas/máximas ao filho
class _Example8 extends StatelessWidget {
  const _Example8();
  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 200, maxWidth: 300, minHeight: 50, maxHeight: 80),
      child: Container(
        color: Colors.pink,
        child: const Center(
          child: Text('ConstrainedBox\nmin 200×50 / max 300×80',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 12)),
        ),
      ),
    );
  }
}

// 9. IntrinsicWidth: faz a Column ter a largura do filho mais largo
class _Example9 extends StatelessWidget {
  const _Example9();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: IntrinsicWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(color: Colors.cyan, height: 30, child: const Center(child: Text('Curto', style: TextStyle(color: Colors.white)))),
            Container(color: Colors.cyan[700], height: 30,
                child: const Center(child: Text('Um texto bem mais longo aqui', style: TextStyle(color: Colors.white)))),
            Container(color: Colors.cyan[900], height: 30, child: const Center(child: Text('Médio texto', style: TextStyle(color: Colors.white)))),
          ],
        ),
      ),
    );
  }
}

// 10. LayoutBuilder: acessa as constraints recebidas do pai em tempo de build
class _Example10 extends StatelessWidget {
  const _Example10();
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        return Container(
          color: w > 350 ? Colors.green : Colors.red,
          height: 60,
          alignment: Alignment.center,
          child: Text(
            'maxWidth = ${w.toStringAsFixed(0)} px\n'
            '${w > 350 ? "LARGO → verde" : "ESTREITO → vermelho"}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        );
      },
    );
  }
}
