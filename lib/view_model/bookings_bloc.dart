import 'package:flutter_bloc/flutter_bloc.dart';
import 'bookings_event.dart';
import 'bookings_state.dart';

const List<BookingItem> _initialBookings = [
  BookingItem(
    id: 'GJ-1042',
    stayName: 'Gandurk Homestay',
    dateRange: '02 Jan - 04 Jan 2027',
    status: 'Upcoming',
    totalNpr: 6400,
  ),
  BookingItem(
    id: 'GJ-1031',
    stayName: 'Lamjung Cottage',
    dateRange: '18 Nov - 20 Nov 2026',
    status: 'Completed',
    totalNpr: 9000,
  ),
  BookingItem(
    id: 'GJ-1019',
    stayName: 'Gurung Homestay',
    dateRange: '09 Oct - 10 Oct 2026',
    status: 'Completed',
    totalNpr: 2800,
  ),
];

class BookingsBloc extends Bloc<BookingsEvent, BookingsState> {
  BookingsBloc() : super(const BookingsState(bookings: _initialBookings)) {
    on<BookingsFilterChanged>((event, emit) {
      emit(state.copyWith(filter: event.filter));
    });
  }
}