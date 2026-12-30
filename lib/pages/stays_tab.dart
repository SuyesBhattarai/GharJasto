 import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../view_model/stays_bloc.dart';
import '../view_model/stays_event.dart';
import '../view_model/stays_state.dart';
import '../widgets/app_inputs.dart';
import 'booking_page.dart';

const List<String> _locations = [
  'All',
  'Ghandruk, Annapurna',
  'Bhaktapur',
  'Pokhara',
];

class StaysTab extends StatelessWidget {
  const StaysTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StaysBloc(),
      child: const _StaysView(),
    );
  }
}

class _StaysView extends StatelessWidget {
  const _StaysView();

  void _showStayDetails(BuildContext context, Homestay stay) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              stay.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.accent,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${stay.location} · ★ ${stay.rating} · Hosted by ${stay.host}',
              style: const TextStyle(fontSize: 13, color: AppTheme.secondary),
            ),
            const SizedBox(height: 12),
            Text(stay.description, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 10),
            Text(
              'Meals: ${stay.mealsIncluded}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.success,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Price: NPR ${stay.priceNpr} / night (+ NPR ${stay.serviceFee} service fee)',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingPage(stay: stay),
                    ),
                  );
                },
                child: const Text(
                  'Book Now',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaysBloc, StaysState>(
      builder: (context, state) {
        final stays = state.visibleStays;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppHeader(title: 'Explore Homestays'),
              const AppLabel('Filter by Location'),
              AppDropdown(
                value: state.selectedLocation,
                items: _locations,
                onChanged: (loc) =>
                    context.read<StaysBloc>().add(StaysLocationChanged(loc)),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: stays.length,
                itemBuilder: (context, index) {
                  final stay = stays[index];
                  final isSaved = state.savedIds.contains(stay.id);
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _showStayDetails(context, stay),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.teal.shade100),
                      ),
                      child: Row(
                        children: [
                          Icon(stay.icon, color: AppTheme.primary, size: 36),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  stay.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.accent,
                                  ),
                                ),
                                Text(
                                  '${stay.location} · ${stay.mealsIncluded}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.secondary,
                                  ),
                                ),
                                Text(
                                  'NPR ${stay.priceNpr}/night · ★ ${stay.rating}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.success,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => context
                                .read<StaysBloc>()
                                .add(StaysToggleSave(stay.id)),
                            icon: Icon(
                              isSaved
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: isSaved
                                  ? AppTheme.primary
                                  : AppTheme.secondary,
                            ),
                          ),
                        ],
                      ),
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