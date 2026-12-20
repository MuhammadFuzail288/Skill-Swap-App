import 'package:flutter/material.dart';

import '../data/categories.dart';
import '../models/skill_post.dart';
import '../theme/app_theme.dart';
import '../utils/date_format.dart';
import 'custom_button.dart';
import 'custom_text_field.dart';
import 'option_sheet.dart';
import 'responsive_body.dart';

/// The form used by BOTH the Add Skill and Edit Skill screens.
/// It validates the input and then hands a [SkillPost] to [onSubmit].
class SkillForm extends StatefulWidget {
  final SkillPost? initialPost;
  final String submitLabel;
  final void Function(SkillPost post) onSubmit;
  final VoidCallback? onCancel;

  const SkillForm({
    super.key,
    this.initialPost,
    required this.submitLabel,
    required this.onSubmit,
    this.onCancel,
  });

  @override
  State<SkillForm> createState() => _SkillFormState();
}

class _SkillFormState extends State<SkillForm> {
  // Limits (shown to the user by the character counters)
  static const int _maxName = 40;
  static const int _maxSkill = 40;
  static const int _maxDescription = 300;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _offeredController;
  late final TextEditingController _wantedController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _categoryController;
  late final TextEditingController _sessionController;

  late String _category;
  DateTime? _session;

  @override
  void initState() {
    super.initState();
    final SkillPost? post = widget.initialPost;
    _nameController = TextEditingController(text: post?.name ?? '');
    _offeredController = TextEditingController(text: post?.offeredSkill ?? '');
    _wantedController = TextEditingController(text: post?.wantedSkill ?? '');
    _descriptionController = TextEditingController(
      text: post?.description ?? '',
    );
    _category = post?.category ?? skillCategories.first;
    _categoryController = TextEditingController(text: _category);
    _session = post?.sessionDateTime;
    _sessionController = TextEditingController(
      text: _session == null ? '' : formatDateTime(_session!),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _offeredController.dispose();
    _wantedController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _sessionController.dispose();
    super.dispose();
  }

  // ---------- Validation ----------

  /// Text must not be empty, must have at least 2 characters and must
  /// contain at least one letter (not only digits or symbols).
  String? _validateText(String? value, String emptyMessage, String label) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return emptyMessage;
    if (text.length < 2) return '$label must have at least 2 characters';
    if (!RegExp(r'\p{L}', unicode: true).hasMatch(text)) {
      return '$label must contain letters, not only numbers or symbols';
    }
    return null;
  }

  String? _validateSession(String? _) {
    final DateTime? session = _session;
    if (session != null && !session.isAfter(DateTime.now())) {
      return 'Choose a date and time in the future';
    }
    return null;
  }

  // ---------- Pickers ----------

  Future<void> _pickCategory() async {
    final String? selected = await showOptionSheet<String>(
      context: context,
      title: 'Choose a category',
      options: skillCategories,
      labelOf: (category) => category,
      selected: _category,
    );
    if (selected == null || !mounted) return;
    setState(() {
      _category = selected;
      _categoryController.text = selected;
    });
  }

  Future<void> _pickSession() async {
    final DateTime now = DateTime.now();
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: (_session != null && _session!.isAfter(now))
          ? _session!
          : now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 5),
    );
    if (date == null || !mounted) return;

    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_session ?? now),
    );
    if (time == null || !mounted) return;

    final DateTime picked = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    setState(() {
      _session = picked;
      _sessionController.text = formatDateTime(picked);
    });
  }

  void _clearSession() {
    setState(() {
      _session = null;
      _sessionController.clear();
    });
  }

  // ---------- Submit ----------

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final SkillPost? old = widget.initialPost;
    widget.onSubmit(
      SkillPost(
        id: old?.id ?? 0,
        name: _nameController.text.trim(),
        offeredSkill: _offeredController.text.trim(),
        wantedSkill: _wantedController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _category,
        createdDate: old?.createdDate ?? DateTime.now(),
        sessionDateTime: _session,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveBody(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: AppTheme.screenPadding,
          children: [
            CustomTextField(
              label: 'Name *',
              hint: 'e.g. Ali Ahmed',
              controller: _nameController,
              maxLength: _maxName,
              textInputAction: TextInputAction.next,
              validator: (value) =>
                  _validateText(value, 'Please enter a name', 'Name'),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            CustomTextField(
              label: 'Skill offered *',
              hint: 'e.g. Photoshop',
              controller: _offeredController,
              maxLength: _maxSkill,
              textInputAction: TextInputAction.next,
              validator: (value) => _validateText(
                value,
                'Please enter the skill you can teach',
                'Skill',
              ),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            CustomTextField(
              label: 'Skill wanted *',
              hint: 'e.g. Web Development',
              controller: _wantedController,
              maxLength: _maxSkill,
              textInputAction: TextInputAction.next,
              validator: (value) => _validateText(
                value,
                'Please enter the skill you want to learn',
                'Skill',
              ),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            CustomTextField(
              label: 'Category',
              hint: 'Choose a category',
              controller: _categoryController,
              readOnly: true,
              onTap: _pickCategory,
              suffixIcon: const Icon(Icons.arrow_drop_down_rounded),
            ),
            const SizedBox(height: AppTheme.spaceMd),
            CustomTextField(
              label: 'Description',
              hint: 'Add a short description',
              controller: _descriptionController,
              maxLines: 3,
              maxLength: _maxDescription,
              keyboardType: TextInputType.multiline,
            ),
            const SizedBox(height: AppTheme.spaceSm),
            CustomTextField(
              label: 'Session date & time (optional)',
              hint: 'Tap to choose a date and time',
              controller: _sessionController,
              readOnly: true,
              onTap: _pickSession,
              validator: _validateSession,
              suffixIcon: _session == null
                  ? const Icon(Icons.calendar_month_rounded)
                  : IconButton(
                      tooltip: 'Clear session',
                      icon: const Icon(Icons.close_rounded),
                      onPressed: _clearSession,
                    ),
            ),
            const SizedBox(height: AppTheme.spaceLg),
            CustomButton(text: widget.submitLabel, onPressed: _submit),
            if (widget.onCancel != null) ...[
              const SizedBox(height: AppTheme.spaceSm),
              CustomButton(
                text: 'Cancel',
                outlined: true,
                onPressed: widget.onCancel!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
