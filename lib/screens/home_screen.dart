import 'package:flutter/material.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(children: [
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('WELCOME BACK', style: TextStyle(color: Color(0xFF20D6C2), letterSpacing: 2, fontSize: 11, fontWeight: FontWeight.bold)),
              SizedBox(height: 7),
              Text('Let’s get moving.', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
            ])),
            Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: const Color(0xFF163B38), borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.bolt, color: Color(0xFF20D6C2), size: 28)),
          ]),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF15534D), Color(0xFF12302F)]),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('YOUR FITNESS JOURNEY', style: TextStyle(fontSize: 11, letterSpacing: 1.5, color: Colors.white70)),
              SizedBox(height: 12),
              Text('Small steps.\\nStrong habits.', style: TextStyle(fontSize: 28, height: 1.2, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Text('Start simple and celebrate every bit of progress.', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 14),
              Row(children: [Icon(Icons.flag_outlined, size: 18), SizedBox(width: 7), Text('Today is a fresh start', style: TextStyle(fontWeight: FontWeight.w600))]),
            ]),
          ),
          const SizedBox(height: 28),
          const SectionTitle(title: 'Your dashboard', subtitle: 'A quick look at your wellness tools'),
          const SizedBox(height: 14),
          const Row(children: [
            Expanded(child: _DashboardTile(icon: Icons.fitness_center, title: '5 exercises', subtitle: 'Beginner workout')),
            SizedBox(width: 12),
            Expanded(child: _DashboardTile(icon: Icons.water_drop, title: 'Water', subtitle: 'Track your intake')),
          ]),
          const SizedBox(height: 12),
          const Row(children: [
            Expanded(child: _DashboardTile(icon: Icons.monitor_weight_outlined, title: 'BMI check', subtitle: 'Know your range')),
            SizedBox(width: 12),
            Expanded(child: _DashboardTile(icon: Icons.favorite_border, title: 'Stay consistent', subtitle: 'One day at a time')),
          ]),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: const Color(0xFF151D22), borderRadius: BorderRadius.circular(18)),
            child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.tips_and_updates_outlined, color: Color(0xFF20D6C2)),
              SizedBox(width: 12),
              Expanded(child: Text('Beginner tip\\nWarm up gently before exercise and take breaks whenever you need them.', style: TextStyle(height: 1.5))),
            ]),
          ),
        ],
      ),
    );
  }
}

class _DashboardTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _DashboardTile({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF151D22), borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: const Color(0xFF20D6C2), size: 25),
        const SizedBox(height: 15),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: .55))),
      ]),
    );
  }
}
