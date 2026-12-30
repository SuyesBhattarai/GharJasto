 import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'stays_event.dart';
import 'stays_state.dart';

const List<Homestay> initialStays = [
  Homestay(
    id: '1',
    name: "Gandruk homestay",
    location: 'Ghandruk, Annapurna',
    host: 'Maya Gurung',
    priceNpr: 2800,
    rating: 4.9,
    icon: Icons.landscape_rounded,
    description:
        'Traditional stone courtyard home with panoramic Annapurna views.',
    mealsIncluded: 'Breakfast & dinner · 2 guests',
    checkIn: 'Thu, 12 Nov 2026 · 2 PM',
    checkOut: 'Sun, 15 Nov 2026 · 11 AM',
    serviceFee: 600,
  ),
  Homestay(
    id: '2',
    name: 'lamjung Homestay',
    location: 'Bhaktapur',
    host: 'Sita Shrestha',
    priceNpr: 3200,
    rating: 4.9,
    icon: Icons.home_work_rounded,
    description:
        'Restored heritage house near Durbar Square with warm Newari meals.',
    mealsIncluded: 'Breakfast & lunch · 2 guests',
    checkIn: 'Fri, 20 Nov 2026 · 2 PM',
    checkOut: 'Sun, 22 Nov 2026 · 11 AM',
    serviceFee: 500,
  ),
  Homestay(
    id: '3',
    name: 'Gurung Homestay',
    location: 'Pokhara',
    host: 'Bikram Gurung',
    priceNpr: 4500,
    rating: 4.8,
    icon: Icons.holiday_village_rounded,
    description:
        'Peaceful hillside cottage overlooking Phewa Lake and Sarangkot.',
    mealsIncluded: 'Breakfast, lunch & dinner',
    checkIn: 'Mon, 01 Dec 2026 · 2 PM',
    checkOut: 'Thu, 04 Dec 2026 · 11 AM',
    serviceFee: 700,
  ),
];

class StaysBloc extends Bloc<StaysEvent, StaysState> {
  StaysBloc() : super(const StaysState(stays: initialStays)) {
    on<StaysLocationChanged>((event, emit) {
      emit(state.copyWith(selectedLocation: event.location));
    });
    on<StaysToggleSave>((event, emit) {
      final updated = Set<String>.from(state.savedIds);
      if (updated.contains(event.stayId)) {
        updated.remove(event.stayId);
      } else {
        updated.add(event.stayId);
      }
      emit(state.copyWith(savedIds: updated));
    });
  }
}