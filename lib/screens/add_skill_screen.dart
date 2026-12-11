import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class AddSkillScreen extends StatefulWidget {
  const AddSkillScreen({super.key});

  @override
  State<AddSkillScreen> createState() => _AddSkillScreenState();
}

class _AddSkillScreenState extends State<AddSkillScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final offeredController = TextEditingController();
  final wantedController = TextEditingController();
  final descriptionController = TextEditingController();

  String category = 'Programming';
  DateTime? sessionDate;

  final categories = [
    'Programming',
    'Design',
    'Language Learning',
    'Business',
    'Other',
  ];

  @override
  void dispose() {
    nameController.dispose();
    offeredController.dispose();
    wantedController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() => sessionDate = date);
    }
  }

  void saveSkill() {
    if (!_formKey.currentState!.validate()) return;

    final skill = SkillPost(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      offered: offeredController.text.trim(),
      wanted: wantedController.text.trim(),
      category: category,
      description: descriptionController.text.trim(),
      sessionDate: sessionDate == null
          ? 'Not scheduled'
          : '${sessionDate!.day}/${sessionDate!.month}/${sessionDate!.year}',
    );

    Navigator.pop(context, skill);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Skill')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                label: 'Your Name',
                hint: 'Enter your name',
                controller: nameController,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Skill You Offer',
                hint: 'e.g. Flutter Development',
                controller: offeredController,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Skill You Want',
                hint: 'e.g. Graphic Design',
                controller: wantedController,
              ),
              const SizedBox(height: 16),

              const Text(
                'Category',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: category,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: categories.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => category = value);
                  }
                },
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: 'Description',
                hint: 'Describe the skill you can teach...',
                controller: descriptionController,
                maxLines: 4,
              ),

              const SizedBox(height: 16),

              OutlinedButton.icon(
                onPressed: chooseDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  sessionDate == null
                      ? 'Choose Session Date (Optional)'
                      : '${sessionDate!.day}/${sessionDate!.month}/${sessionDate!.year}',
                ),
              ),

              const SizedBox(height: 25),

              CustomButton(
                text: 'Save Skill',
                icon: Icons.save,
                onPressed: saveSkill,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
