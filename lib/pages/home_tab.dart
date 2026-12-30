 import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../view_model/stays_bloc.dart';
import '../widgets/app_inputs.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key, required this.role, required this.onTabSelected});

  final String role;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        AppHeader(title: 'Welcome, $role'),
        const SizedBox(height: 6),
        const Text(
          'Discover warm homestays across Nepal',
          style: TextStyle(fontSize: 13, color: AppTheme.secondary),
        ),
        const SizedBox(height: 18),
        ...initialStays.map(
          (stay) => Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.teal.shade100),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        stay.icon,
                        size: 32,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stay.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.accent,
                            ),
                          ),
                          Text(
                            '${stay.location} · ★ ${stay.rating}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  stay.description,
                  style: const TextStyle(fontSize: 13, color: AppTheme.secondary),
                ),
                const SizedBox(height: 8),
                Text(
                  'NPR ${stay.priceNpr}/night · ${stay.mealsIncluded}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.success,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => onTabSelected(1),
                    child: const Text('Continue'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}