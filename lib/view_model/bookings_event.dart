abstract class BookingsEvent {
  const BookingsEvent();
}

class BookingsFilterChanged extends BookingsEvent {
  const BookingsFilterChanged(this.filter);

  final String filter;
}