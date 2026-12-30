import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_inputs.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key, required this.role});

  final String role;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const AppHeader(title: 'Profile', showLogout: true),
          const SizedBox(height: 30),
          CircleAvatar(
            radius: 44,
            backgroundColor: AppTheme.surface,
            child: const Icon(
              Icons.person_rounded,
              size: 48,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'GharJasto $role',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.accent,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'traveler@gharjasto.com',
            style: TextStyle(fontSize: 14, color: AppTheme.secondary),
          ),
        ],
      ),
    );
  }
}