import 'package:flutter/material.dart';
import '../widgets/section_title.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController(text: 'Fitness Beginner');
  final _ageController = TextEditingController(text: '20');
  String _level = 'Beginner';

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      const SectionTitle(title: 'Your profile', subtitle: 'Keep your basic details up to date'),
      const SizedBox(height: 25),
      Center(child: Container(width: 92, height: 92, decoration: const BoxDecoration(color: Color(0xFF153B38), shape: BoxShape.circle), child: const Icon(Icons.person, color: Color(0xFF20D6C2), size: 48))),
      const SizedBox(height: 24),
      TextField(controller: _nameController, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Your name', prefixIcon: Icon(Icons.person_outline))),
      const SizedBox(height: 14),
      TextField(controller: _ageController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Age', prefixIcon: Icon(Icons.cake_outlined))),
      const SizedBox(height: 14),
      DropdownButtonFormField<String>(value: _level, decoration: const InputDecoration(labelText: 'Fitness level', prefixIcon: Icon(Icons.trending_up)), items: const [
        DropdownMenuItem(value: 'Beginner', child: Text('Beginner')),
        DropdownMenuItem(value: 'Intermediate', child: Text('Intermediate')),
        DropdownMenuItem(value: 'Advanced', child: Text('Advanced')),
      ], onChanged: (value) { if (value != null) setState(() => _level = value); }),
      const SizedBox(height: 22),
      SizedBox(height: 52, child: ElevatedButton.icon(onPressed: () {
        final age = int.tryParse(_ageController.text);
        if (_nameController.text.trim().isEmpty || age == null || age < 1 || age > 120) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a name and a valid age.')));
          return;
        }
        FocusScope.of(context).unfocus();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated for this session.')));
      }, icon: const Icon(Icons.save_outlined), label: const Text('Save profile'))),
      const SizedBox(height: 16),
      Text('Your details stay on this screen for the current app session. No account or cloud storage is used.', style: TextStyle(color: Colors.white.withValues(alpha: .55), height: 1.5, fontSize: 12)),
    ]));
  }
}
