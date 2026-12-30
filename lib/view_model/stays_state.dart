 import 'package:flutter/material.dart';

class Homestay {
  const Homestay({
    required this.id,
    required this.name,
    required this.location,
    required this.host,
    required this.priceNpr,
    required this.rating,
    required this.icon,
    required this.description,
    required this.mealsIncluded,
    required this.checkIn,
    required this.checkOut,
    required this.serviceFee,
  });

  final String id;
  final String name;
  final String location;
  final String host;
  final int priceNpr;
  final double rating;
  final IconData icon;
  final String description;
  final String mealsIncluded;
  final String checkIn;
  final String checkOut;
  final int serviceFee;
}

class StaysState {
  const StaysState({
    required this.stays,
    this.selectedLocation = 'All',
    this.savedIds = const {'1'},
  });

  final List<Homestay> stays;
  final String selectedLocation;
  final Set<String> savedIds;

  List<Homestay> get visibleStays {
    if (selectedLocation == 'All') return stays;
    return stays.where((s) => s.location == selectedLocation).toList();
  }

  StaysState copyWith({
    String? selectedLocation,
    Set<String>? savedIds,
  }) {
    return StaysState(
      stays: stays,
      selectedLocation: selectedLocation ?? this.selectedLocation,
      savedIds: savedIds ?? this.savedIds,
    );
  }
}