import 'package:flutter/material.dart';
import '../models/hike.dart';
import '../db/database_helper.dart';

class HikeAddPage extends StatefulWidget {
  const HikeAddPage({Key? key}) : super(key: key);

  @override
  State<HikeAddPage> createState() => _HikeAddPageState();
}

class _HikeAddPageState extends State<HikeAddPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  String _parking = 'Yes';
  final _lengthCtrl = TextEditingController();
  String _difficulty = 'Easy';
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _locationCtrl.dispose();
    _dateCtrl.dispose();
    _lengthCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    DateTime initial = DateTime.now();
    try {
      initial = DateTime.parse(_dateCtrl.text);
    } catch (_) {}
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) _dateCtrl.text = picked.toIso8601String().split('T')[0];
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final hike = Hike(
        name: _nameCtrl.text.trim(),
        location: _locationCtrl.text.trim(),
        date: _dateCtrl.text.trim(),
        parking: _parking,
        lengthKm: double.tryParse(_lengthCtrl.text.trim()) ?? 0.0,
        difficulty: _difficulty,
        description: _descCtrl.text.trim(),
      );
      await DatabaseHelper.instance.insertHike(hike);
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Hike')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Name *'), validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null),
              TextFormField(controller: _locationCtrl, decoration: const InputDecoration(labelText: 'Location *'), validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null),
              TextFormField(
                controller: _dateCtrl,
                readOnly: true,
                decoration: InputDecoration(labelText: 'Date *', suffixIcon: IconButton(icon: const Icon(Icons.calendar_today), onPressed: _pickDate)),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              DropdownButtonFormField<String>(
                value: _parking,
                items: ['Yes', 'No'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => _parking = v ?? 'Yes'),
                decoration: const InputDecoration(labelText: 'Parking available *'),
              ),
              TextFormField(
                controller: _lengthCtrl,
                decoration: const InputDecoration(labelText: 'Length (km) *'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Required';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0) return 'Invalid number';
                  return null;
                },
              ),
              DropdownButtonFormField<String>(
                value: _difficulty,
                items: ['Easy', 'Moderate', 'Hard'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => _difficulty = v ?? 'Easy'),
                decoration: const InputDecoration(labelText: 'Difficulty *'),
              ),
              TextFormField(controller: _descCtrl, decoration: const InputDecoration(labelText: 'Description (optional)'), maxLines: 2),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _save, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
