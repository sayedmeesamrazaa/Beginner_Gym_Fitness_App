import 'package:flutter/material.dart';
import '../data/exercises.dart';
import '../widgets/section_title.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});
  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  final Set<int> _completed = {};

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(20), children: [
        const SectionTitle(title: 'Beginner workout', subtitle: 'Five simple movements to get started'),
        const SizedBox(height: 16),
        LinearProgressIndicator(value: _completed.length / beginnerExercises.length, minHeight: 7, borderRadius: BorderRadius.circular(10), backgroundColor: const Color(0xFF263238)),
        const SizedBox(height: 8),
        Text('${_completed.length} of ${beginnerExercises.length} completed', style: TextStyle(color: Colors.white.withValues(alpha: .6))),
        const SizedBox(height: 18),
        ...List.generate(beginnerExercises.length, (index) {
          final exercise = beginnerExercises[index];
          final done = _completed.contains(index);
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF151D22), borderRadius: BorderRadius.circular(18), border: Border.all(color: done ? const Color(0xFF20D6C2) : Colors.transparent)),
            child: Row(children: [
              Text(exercise.icon, style: const TextStyle(fontSize: 30)),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(exercise.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 5),
                Text(exercise.detail, style: TextStyle(color: Colors.white.withValues(alpha: .62), fontSize: 12)),
                const SizedBox(height: 7),
                Text(exercise.duration, style: const TextStyle(color: Color(0xFF20D6C2), fontSize: 12, fontWeight: FontWeight.w600)),
              ])),
              Checkbox(value: done, activeColor: const Color(0xFF20D6C2), onChanged: (value) => setState(() { if (value == true) { _completed.add(index); } else { _completed.remove(index); } })),
            ]),
          );
        }),
        TextButton.icon(onPressed: () => setState(_completed.clear), icon: const Icon(Icons.refresh), label: const Text('Reset workout')),
      ]),
    );
  }
}
