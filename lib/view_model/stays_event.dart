abstract class StaysEvent {
  const StaysEvent();
}

class StaysLocationChanged extends StaysEvent {
  const StaysLocationChanged(this.location);

  final String location;
}

class StaysToggleSave extends StaysEvent {
  const StaysToggleSave(this.stayId);

  final String stayId;
}