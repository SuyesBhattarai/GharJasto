 import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../view_model/stays_state.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key, required this.stay, this.nights = 3});

  final Homestay stay;
  final int nights;

  @override
  Widget build(BuildContext context) {
    final int staySubtotal = stay.priceNpr * nights;
    final int total = staySubtotal + stay.serviceFee;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.accent),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        children: [
          const Text(
            'A few details, then home',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F3A32),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Review your request · No payment yet',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.brown.shade100),
            ),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(stay.icon, size: 36, color: AppTheme.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stay.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F3A32),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        stay.location,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '★ ${stay.rating} · Hosted by ${stay.host}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF1F3A32),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Your village stay',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F3A32),
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow(label: 'Check-in', value: stay.checkIn),
          const SizedBox(height: 10),
          _InfoRow(label: 'Check-out', value: stay.checkOut),
          const SizedBox(height: 10),
          const _InfoRow(label: 'Guests & rooms', value: '2 adults · 1 room'),
          const SizedBox(height: 10),
          const Text(
            'Edit dates or guests',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.primary,
            ),
          ),
          const Divider(height: 32),
          const Text(
            'Clear prices. No surprises.',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F3A32),
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow(
            label: 'NPR ${stay.priceNpr} × $nights nights',
            value: 'NPR $staySubtotal',
          ),
          const SizedBox(height: 10),
          _InfoRow(
            label: stay.mealsIncluded,
            value: 'Included',
          ),
          const SizedBox(height: 10),
          _InfoRow(
            label: 'GharJasto service fee',
            value: 'NPR ${stay.serviceFee}',
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total · NPR',
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              Text(
                '$total',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'All applicable taxes included.',
            style: TextStyle(fontSize: 12, color: Colors.black45),
          ),
          const SizedBox(height: 22),
          const Text(
            'Guest contact',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F3A32),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.brown.shade100),
            ),
            child: const Row(
              children: [
                Icon(Icons.person_outline, color: Color(0xFF1F3A32)),
                SizedBox(width: 10),
                Text(
                  'Suyes Bhattarai · +977 9841 234 567',
                  style: TextStyle(fontSize: 14, color: Color(0xFF1F3A32)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Booking requested for ${stay.name}!'),
                    backgroundColor: AppTheme.success,
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text(
                'Confirm Request',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F3A32),
          ),
        ),
      ],
    );
  }
}