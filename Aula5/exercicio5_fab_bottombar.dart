import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercício 5 - BottomAppBar with FAB',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const BottomBarWithFabScreen(),
    );
  }
}

class BottomBarWithFabScreen extends StatefulWidget {
  const BottomBarWithFabScreen({super.key});

  @override
  State<BottomBarWithFabScreen> createState() => _BottomBarWithFabScreenState();
}

class _BottomBarWithFabScreenState extends State<BottomBarWithFabScreen>
    with SingleTickerProviderStateMixin {
  int _currentTab = 0;

  // Controla se o Speed Dial está aberto
  bool _fabOpen = false;

  late final AnimationController _animController;
  late final Animation<double> _rotateAnim;
  late final Animation<double> _expandAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _rotateAnim = Tween<double>(begin: 0, end: 0.625).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _expandAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _toggleFab() {
    setState(() => _fabOpen = !_fabOpen);
    if (_fabOpen) {
      _animController.forward();
    } else {
      _animController.reverse();
    }
  }

  void _closeFab() {
    if (_fabOpen) _toggleFab();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BottomAppBar with FAB'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: GestureDetector(
        onTap: _closeFab,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // ── Conteúdo da aba ───────────────────────────────────
            Center(
              child: Text(
                'TAB: $_currentTab',
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),

            // ── Speed Dial (opções do FAB) ─────────────────────────
            Positioned(
              bottom: 80,
              child: FadeTransition(
                opacity: _expandAnim,
                child: SizeTransition(
                  sizeFactor: _expandAnim,
                  axisAlignment: -1,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _SpeedDialOption(
                        icon: Icons.folder,
                        label: 'Pasta',
                        onTap: () {
                          _closeFab();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Pasta selecionada')),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      _SpeedDialOption(
                        icon: Icons.mail,
                        label: 'E-mail',
                        onTap: () {
                          _closeFab();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('E-mail selecionado')),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      _SpeedDialOption(
                        icon: Icons.phone,
                        label: 'Ligar',
                        onTap: () {
                          _closeFab();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Ligar selecionado')),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // ── FAB centralizado no BottomAppBar ──────────────────────────
      floatingActionButton: RotationTransition(
        turns: _rotateAnim,
        child: FloatingActionButton(
          onPressed: _toggleFab,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ── Lado esquerdo ───────────────────────────────────
            Row(
              children: [
                _BottomBarItem(
                  icon: Icons.menu,
                  label: 'This',
                  selected: _currentTab == 0,
                  onTap: () => setState(() { _currentTab = 0; _closeFab(); }),
                ),
                _BottomBarItem(
                  icon: Icons.diamond_outlined,
                  label: 'Is',
                  selected: _currentTab == 1,
                  onTap: () => setState(() { _currentTab = 1; _closeFab(); }),
                ),
              ],
            ),
            // ── Lado direito ────────────────────────────────────
            Row(
              children: [
                _BottomBarItem(
                  icon: Icons.grid_view,
                  label: 'Bottom',
                  selected: _currentTab == 3,
                  onTap: () => setState(() { _currentTab = 3; _closeFab(); }),
                ),
                _BottomBarItem(
                  icon: Icons.warning_amber,
                  label: 'Bar',
                  selected: _currentTab == 4,
                  onTap: () => setState(() { _currentTab = 4; _closeFab(); }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Botão individual do BottomAppBar ─────────────────────────────────────────
class _BottomBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _BottomBarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.blue : Colors.grey;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            Text(label, style: TextStyle(fontSize: 10, color: color)),
          ],
        ),
      ),
    );
  }
}

// ─── Opção do Speed Dial ──────────────────────────────────────────────────────
class _SpeedDialOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SpeedDialOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(width: 8),
        FloatingActionButton.small(
          heroTag: label,
          onPressed: onTap,
          child: Icon(icon),
        ),
      ],
    );
  }
}
