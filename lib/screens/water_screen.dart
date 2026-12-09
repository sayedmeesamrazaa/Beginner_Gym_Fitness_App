import 'package:flutter/material.dart';
import '../widgets/section_title.dart';

class WaterScreen extends StatefulWidget {
  const WaterScreen({super.key});
  @override
  State<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {
  int _glasses = 0;
  static const int _goal = 8;

  @override
  Widget build(BuildContext context) {
    final progress = (_glasses / _goal).clamp(0.0, 1.0);
    return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      const SectionTitle(title: 'Water tracker', subtitle: 'Keep an eye on your daily hydration'),
      const SizedBox(height: 26),
      Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: const Color(0xFF151D22), borderRadius: BorderRadius.circular(22)), child: Column(children: [
        const Icon(Icons.water_drop, color: Color(0xFF20D6C2), size: 65),
        const SizedBox(height: 12),
        Text('$_glasses / $_goal glasses', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text('Daily goal', style: TextStyle(color: Colors.white.withValues(alpha: .6))),
        const SizedBox(height: 22),
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: progress, minHeight: 12, backgroundColor: const Color(0xFF29353B))),
        const SizedBox(height: 24),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          _roundButton(Icons.remove, () => setState(() => _glasses = (_glasses - 1).clamp(0, 99))),
          const SizedBox(width: 24),
          _roundButton(Icons.add, () => setState(() => _glasses = (_glasses + 1).clamp(0, 99)), filled: true),
        ]),
      ])),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF153B38), borderRadius: BorderRadius.circular(16)), child: const Text('Tip: Sip water regularly throughout the day. Your needs can vary with activity, weather, and health.', style: TextStyle(height: 1.5))),
      const SizedBox(height: 12),
      TextButton.icon(onPressed: () => setState(() => _glasses = 0), icon: const Icon(Icons.refresh), label: const Text('Reset today')),
    ]));
  }

  Widget _roundButton(IconData icon, VoidCallback onTap, {bool filled = false}) {
    return Material(color: filled ? const Color(0xFF20D6C2) : const Color(0xFF26343A), shape: const CircleBorder(), child: InkWell(customBorder: const CircleBorder(), onTap: onTap, child: SizedBox(width: 58, height: 58, child: Icon(icon, color: filled ? Colors.black : Colors.white, size: 28))));
  }
}
