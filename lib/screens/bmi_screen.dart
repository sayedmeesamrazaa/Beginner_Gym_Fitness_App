import 'package:flutter/material.dart';
import '../widgets/section_title.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});
  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final _heightController = TextEditingController(text: '170');
  final _weightController = TextEditingController(text: '65');
  double? _bmi;
  String _category = '';

  void _calculate() {
    final height = double.tryParse(_heightController.text.trim());
    final weight = double.tryParse(_weightController.text.trim());
    if (height == null || weight == null || height <= 0 || weight <= 0 || height > 250 || weight > 500) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter a valid height (cm) and weight (kg).')));
      return;
    }
    final value = weight / ((height / 100) * (height / 100));
    setState(() {
      _bmi = value;
      _category = value < 18.5 ? 'Below usual range' : value < 25 ? 'Usual range' : value < 30 ? 'Above usual range' : 'High range';
    });
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      const SectionTitle(title: 'BMI calculator', subtitle: 'A simple height-to-weight estimate'),
      const SizedBox(height: 22),
      _field('Height (cm)', _heightController, Icons.height),
      const SizedBox(height: 14),
      _field('Weight (kg)', _weightController, Icons.monitor_weight_outlined),
      const SizedBox(height: 20),
      SizedBox(height: 52, child: ElevatedButton(onPressed: _calculate, child: const Text('Calculate BMI', style: TextStyle(fontWeight: FontWeight.bold)))),
      if (_bmi != null) ...[
        const SizedBox(height: 24),
        Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: const Color(0xFF153B38), borderRadius: BorderRadius.circular(20)), child: Column(children: [
          const Text('YOUR BMI', style: TextStyle(letterSpacing: 2, color: Colors.white70)),
          const SizedBox(height: 8),
          Text(_bmi!.toStringAsFixed(1), style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF20D6C2))),
          Text(_category, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        ])),
      ],
      const SizedBox(height: 20),
      Text('BMI is a screening estimate and does not measure overall health. Adult BMI categories may not be appropriate for children or teenagers; ask a qualified health professional for interpretation.', style: TextStyle(color: Colors.white.withValues(alpha: .55), height: 1.5, fontSize: 12)),
    ]) );
  }

  Widget _field(String label, TextEditingController controller, IconData icon) {
    return TextField(controller: controller, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)));
  }
}
