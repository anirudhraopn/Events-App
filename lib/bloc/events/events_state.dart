import 'package:event_gallery/models/event.dart';

sealed class EventsState {
  const EventsState();
}

class EventsLoading extends EventsState {}

class EventsError extends EventsState {}

class EventsReady extends EventsState {
  final List<Event> events;

  const EventsReady({required this.events});
}

class EventLiked extends EventsState {}

class EventUnliked extends EventsState {}
