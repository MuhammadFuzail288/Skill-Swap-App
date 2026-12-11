import 'package:flutter/material.dart';

import '../models/skill_post.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class EditSkillScreen extends StatefulWidget {
  final SkillPost skill;

  const EditSkillScreen({super.key, required this.skill});

  @override
  State<EditSkillScreen> createState() => _EditSkillScreenState();
}

class _EditSkillScreenState extends State<EditSkillScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController offeredController;
  late TextEditingController wantedController;
  late TextEditingController descriptionController;

  late String category;

  final categories = [
    'Programming',
    'Design',
    'Language Learning',
    'Business',
    'Other',
  ];

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.skill.name);
    offeredController = TextEditingController(text: widget.skill.offered);
    wantedController = TextEditingController(text: widget.skill.wanted);
    descriptionController = TextEditingController(
      text: widget.skill.description,
    );

    category = categories.contains(widget.skill.category)
        ? widget.skill.category
        : 'Other';
  }

  @override
  void dispose() {
    nameController.dispose();
    offeredController.dispose();
    wantedController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void updateSkill() {
    if (!_formKey.currentState!.validate()) return;

    final updatedSkill = SkillPost(
      id: widget.skill.id,
      name: nameController.text.trim(),
      offered: offeredController.text.trim(),
      wanted: wantedController.text.trim(),
      category: category,
      description: descriptionController.text.trim(),
      sessionDate: widget.skill.sessionDate,
    );

    Navigator.pop(context, updatedSkill);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Skill')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'Your Name',
                hint: 'Enter your name',
                controller: nameController,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Skill You Offer',
                hint: 'Enter offered skill',
                controller: offeredController,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Skill You Want',
                hint: 'Enter wanted skill',
                controller: wantedController,
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: category,
                decoration: const InputDecoration(labelText: 'Category'),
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
                hint: 'Enter description',
                controller: descriptionController,
                maxLines: 4,
              ),
              const SizedBox(height: 25),

              CustomButton(
                text: 'Save Changes',
                icon: Icons.save,
                onPressed: updateSkill,
              ),
              const SizedBox(height: 10),

              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
