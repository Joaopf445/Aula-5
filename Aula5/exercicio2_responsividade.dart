import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercício 2 - Responsividade',
      theme: ThemeData(colorSchemeSeed: Colors.blueGrey, useMaterial3: true),
      home: const ResponsiveScreen(),
    );
  }
}

// Dados usados em ambos os layouts
const _languages = ['Dart', 'JavaScript', 'PHP', 'C++'];

// ─── Layout PORTRAIT (largura < 600px) ────────────────────────────────────────
class _PortraitLayout extends StatelessWidget {
  const _PortraitLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Título + botões
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            children: [
              const Text(
                'Cheetah Coding',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: () {}, child: const Text('BUTTON 1')),
                  const SizedBox(width: 12),
                  ElevatedButton(onPressed: () {}, child: const Text('BUTTON 2')),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        // Lista de linguagens
        Expanded(
          child: ListView.separated(
            itemCount: _languages.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) => ListTile(
              title: Text(
                _languages[index],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Layout LANDSCAPE (largura >= 600px) ──────────────────────────────────────
class _LandscapeLayout extends StatelessWidget {
  const _LandscapeLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Painel esquerdo: título e botões
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Cheetah Coding',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: () {}, child: const Text('BUTTON 1')),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: () {}, child: const Text('BUTTON 2')),
                  ),
                ],
              ),
            ),
          ),
        ),
        const VerticalDivider(width: 1),
        // Painel direito: lista de linguagens
        Expanded(
          child: ListView.separated(
            itemCount: _languages.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) => ListTile(
              title: Text(
                _languages[index],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Tela principal com LayoutBuilder ─────────────────────────────────────────
class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Layouts'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.black,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return const _PortraitLayout();
          }
          return const _LandscapeLayout();
        },
      ),
    );
  }
}
