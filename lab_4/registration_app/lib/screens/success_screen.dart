import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/registration_model.dart';

class SuccessScreen extends StatelessWidget {
  final RegistrationModel model;

  const SuccessScreen({super.key, required this.model});

  Widget _infoRow(BuildContext context, IconData icon, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final genderLabel = {
      'male': 'Мужской',
      'female': 'Женский',
      'other': 'Другой',
    }[model.gender] ?? model.gender;

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceVariant.withOpacity(0.3),
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        title: const Text('Регистрация завершена'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 16),

          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.primaryContainer,
              ),
              child: Icon(
                Icons.check_circle_outline,
                size: 60,
                color: theme.colorScheme.primary,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'Добро пожаловать,\n${model.name}! 🎉',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Ваш аккаунт успешно создан',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 32),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: theme.colorScheme.outline.withOpacity(0.2),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Данные аккаунта',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Divider(height: 24),
                  _infoRow(context, Icons.badge_outlined, 'Имя', model.name),
                  _infoRow(context, Icons.email_outlined, 'Email', model.email),
                  _infoRow(context, Icons.wc_outlined, 'Пол', genderLabel),
                  if (model.birthDate != null)
                    _infoRow(
                      context,
                      Icons.cake_outlined,
                      'Дата рождения',
                      DateFormat('dd MMMM yyyy', 'ru').format(model.birthDate!),
                    ),
                  _infoRow(
                    context,
                    Icons.work_outline,
                    'Опыт',
                    '${model.experienceYears.round()} лет',
                  ),
                  if (model.interests.isNotEmpty)
                    _infoRow(
                      context,
                      Icons.interests_outlined,
                      'Интересы',
                      model.interests.join(', '),
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: theme.colorScheme.outline.withOpacity(0.2),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _settingRow(
                    context,
                    Icons.notifications_outlined,
                    'Уведомления',
                    model.enableNotifications,
                  ),
                  const Divider(),
                  _settingRow(
                    context,
                    Icons.mail_outline,
                    'Рассылка',
                    model.subscribeToNewsletter,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            icon: const Icon(Icons.home_outlined),
            label: const Text(
              'На главную',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            style: FilledButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _settingRow(
    BuildContext context,
    IconData icon,
    String label,
    bool enabled,
  ) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(child: Text(label)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: enabled
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.surfaceVariant,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            enabled ? 'Вкл' : 'Выкл',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: enabled
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
