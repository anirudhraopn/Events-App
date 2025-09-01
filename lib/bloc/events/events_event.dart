sealed class EventsEvent {
  const EventsEvent();
}

class FetchEvent extends EventsEvent {}

class LikeEvent {
  final String id;

  LikeEvent({required this.id});
}

class UnlikeEvent {
  final String id;

  UnlikeEvent({required this.id});
}
