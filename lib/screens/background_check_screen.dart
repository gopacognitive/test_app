import 'package:flutter/material.dart';
import 'case_details_screen.dart';

class BackgroundCheckScreen extends StatefulWidget {
  static const route = '/bg-check';
  const BackgroundCheckScreen({super.key});

  @override
  State<BackgroundCheckScreen> createState() => _BackgroundCheckScreenState();
}

class _BackgroundCheckScreenState extends State<BackgroundCheckScreen> {
  final key = GlobalKey<FormState>();
  final name = TextEditingController();
  final dob = TextEditingController();
  final id = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButton(), title: const Text('Run Background Check')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: key,
          child: Column(
            children: [
              TextFormField(controller: name, decoration: const InputDecoration(labelText: 'Full name', border: OutlineInputBorder()), validator: (v)=>v!.isEmpty?'Required':null),
              const SizedBox(height: 12),
              TextFormField(controller: dob, decoration: const InputDecoration(labelText: 'Date of birth', hintText: 'YYYY-MM-DD', border: OutlineInputBorder()), validator:(v)=>v!.isEmpty?'Required':null),
              const SizedBox(height: 12),
              TextFormField(controller: id, decoration: const InputDecoration(labelText: 'ID number', border: OutlineInputBorder()), validator:(v)=>v!.isEmpty?'Required':null),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (key.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Submitting background check…')));
                      Navigator.pushNamed(context, CaseDetailsScreen.route);
                    }
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
