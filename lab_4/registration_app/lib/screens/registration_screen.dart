import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/registration_model.dart';
import '../widgets/section_card.dart';
import 'success_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _model = RegistrationModel();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  final List<String> _allInterests = [
    'Flutter',
    'Дизайн',
    'Аналитика',
    'ML / AI',
    'Backend',
    'DevOps',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _model.birthDate ?? DateTime(now.year - 18),
      firstDate: DateTime(1940),
      lastDate: DateTime(now.year - 14),
      helpText: 'Выберите дату рождения',
      locale: const Locale('ru'),
    );
    if (picked != null) {
      setState(() => _model.birthDate = picked);
    }
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    if (_model.birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Укажите дату рождения'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    if (!_model.agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Необходимо принять условия использования'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      _model
        ..name = _nameController.text.trim()
        ..email = _emailController.text.trim()
        ..password = _passwordController.text;

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => SuccessScreen(model: _model),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceVariant.withOpacity(0.3),
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        title: const Text(
          'Создать аккаунт',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          children: [
            SectionCard(
              title: 'Личные данные',
              icon: Icons.person_outline,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Имя и фамилия',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Введите имя';
                    }
                    if (v.trim().length < 2) {
                      return 'Имя слишком короткое';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Введите email';
                    }
                    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                    if (!emailRegex.hasMatch(v.trim())) {
                      return 'Некорректный email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Пароль',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ),
                  obscureText: _obscurePassword,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Введите пароль';
                    if (v.length < 6) return 'Минимум 6 символов';
                    if (!v.contains(RegExp(r'[0-9]'))) {
                      return 'Пароль должен содержать цифру';
                    }
                    return null;
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            SectionCard(
              title: 'Дата рождения',
              icon: Icons.cake_outlined,
              children: [
                InkWell(
                  onTap: _pickDate,
                  borderRadius: BorderRadius.circular(12),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Дата рождения',
                      prefixIcon: const Icon(Icons.calendar_today_outlined),
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _model.birthDate == null
                          ? 'Не выбрана'
                          : DateFormat('dd MMMM yyyy', 'ru').format(_model.birthDate!),
                      style: TextStyle(
                        color: _model.birthDate == null
                            ? theme.hintColor
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            SectionCard(
              title: 'Пол',
              icon: Icons.wc_outlined,
              children: [
                ...[
                  ('male', 'Мужской', Icons.male),
                  ('female', 'Женский', Icons.female),
                  ('other', 'Другой', Icons.transgender),
                ].map(
                  (item) => RadioListTile<String>(
                    value: item.$1,
                    groupValue: _model.gender,
                    title: Row(
                      children: [
                        Icon(item.$3, size: 20),
                        const SizedBox(width: 8),
                        Text(item.$2),
                      ],
                    ),
                    onChanged: (v) => setState(() => _model.gender = v!),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            SectionCard(
              title: 'Опыт в разработке',
              icon: Icons.work_outline,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Лет опыта:', style: theme.textTheme.bodyMedium),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${_model.experienceYears.round()} лет',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _model.experienceYears,
                  min: 0,
                  max: 20,
                  divisions: 20,
                  label: '${_model.experienceYears.round()} лет',
                  onChanged: (v) => setState(() => _model.experienceYears = v),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('0', style: theme.textTheme.bodySmall),
                    Text('10', style: theme.textTheme.bodySmall),
                    Text('20', style: theme.textTheme.bodySmall),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            SectionCard(
              title: 'Интересы',
              icon: Icons.interests_outlined,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: _allInterests.map((interest) {
                    final selected = _model.interests.contains(interest);
                    return FilterChip(
                      label: Text(interest),
                      selected: selected,
                      onSelected: (val) {
                        setState(() {
                          if (val) {
                            _model.interests = [..._model.interests, interest];
                          } else {
                            _model.interests = _model.interests.where((i) => i != interest).toList();
                          }
                        });
                      },
                      avatar: Checkbox(
                        value: selected,
                        onChanged: null,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),

            const SizedBox(height: 16),

            SectionCard(
              title: 'Настройки аккаунта',
              icon: Icons.settings_outlined,
              children: [
                SwitchListTile(
                  title: const Text('Уведомления'),
                  subtitle: const Text('Получать push-уведомления'),
                  value: _model.enableNotifications,
                  onChanged: (v) => setState(() => _model.enableNotifications = v),
                  secondary: const Icon(Icons.notifications_outlined),
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                SwitchListTile(
                  title: const Text('Рассылка'),
                  subtitle: const Text('Получать новости и обновления'),
                  value: _model.subscribeToNewsletter,
                  onChanged: (v) => setState(() => _model.subscribeToNewsletter = v),
                  secondary: const Icon(Icons.mail_outline),
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                CheckboxListTile(
                  title: const Text('Принимаю условия использования'),
                  subtitle: Text(
                    'Пользовательское соглашение и политика конфиденциальности',
                    style: TextStyle(
                      color: _model.agreeToTerms
                          ? null
                          : theme.colorScheme.error.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                  value: _model.agreeToTerms,
                  onChanged: (v) => setState(() => _model.agreeToTerms = v ?? false),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),

            const SizedBox(height: 28),

            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.how_to_reg_outlined),
              label: const Text(
                'Зарегистрироваться',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {},
              child: const Text('Уже есть аккаунт? Войти'),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
