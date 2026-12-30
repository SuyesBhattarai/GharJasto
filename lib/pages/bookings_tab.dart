import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../view_model/bookings_bloc.dart';
import '../view_model/bookings_event.dart';
import '../view_model/bookings_state.dart';
import '../widgets/app_inputs.dart';

const List<String> _filters = ['All', 'Upcoming', 'Completed'];

class BookingsTab extends StatelessWidget {
  const BookingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookingsBloc(),
      child: const _BookingsView(),
    );
  }
}

class _BookingsView extends StatelessWidget {
  const _BookingsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingsBloc, BookingsState>(
      builder: (context, state) {
        final bookings = state.visibleBookings;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppHeader(title: 'My Bookings'),
              const AppLabel('Filter by Status'),
              AppDropdown(
                value: state.filter,
                items: _filters,
                onChanged: (value) => context
                    .read<BookingsBloc>()
                    .add(BookingsFilterChanged(value)),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: bookings.length,
                itemBuilder: (context, index) {
                  final b = bookings[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.teal),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '#${b.id} • ${b.dateRange}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.secondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          b.stayName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.accent,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Status: ${b.status} • Total: NPR ${b.totalNpr}',
                          style: TextStyle(
                            fontSize: 13,
                            color: b.status == 'Upcoming'
                                ? AppTheme.primary
                                : AppTheme.success,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}