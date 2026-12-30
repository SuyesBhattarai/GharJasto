class BookingItem {
  const BookingItem({
    required this.id,
    required this.stayName,
    required this.dateRange,
    required this.status,
    required this.totalNpr,
  });

  final String id;
  final String stayName;
  final String dateRange;
  final String status;
  final int totalNpr;
}

class BookingsState {
  const BookingsState({
    required this.bookings,
    this.filter = 'All',
  });

  final List<BookingItem> bookings;
  final String filter;

  List<BookingItem> get visibleBookings {
    if (filter == 'All') return bookings;
    return bookings.where((b) => b.status == filter).toList();
  }

  BookingsState copyWith({String? filter}) {
    return BookingsState(
      bookings: bookings,
      filter: filter ?? this.filter,
    );
  }
}