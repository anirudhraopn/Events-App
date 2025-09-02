import 'dart:async';

import 'package:event_gallery/bloc/events/events_event.dart';
import 'package:event_gallery/bloc/events/events_state.dart';
import 'package:event_gallery/config/api_key.dart';
import 'package:event_gallery/config/config.dart';
import 'package:event_gallery/dummy_data/dummy_data.dart';
import 'package:event_gallery/models/event.dart';
import 'package:event_gallery/services/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventsBloc extends Bloc<EventsEvent, EventsState> {
  final ApiService apiService;
  EventsBloc(
    this.apiService, [
    super.initialState = const EventsReady(events: []),
  ]) {
    on<FetchEvent>((event, emit) async => await _fetchEvents(event, emit));
  }

  final List<Event> _events = [];

  FutureOr<void> _fetchEvents(
    FetchEvent event,
    Emitter<EventsState> emit,
  ) async {
    emit(EventsLoading());
    final response = await apiService.get(
      'https://$mockApiKey.mockapi.io/events',
    );
    if (response == null || response.data is! List) {
      emit(EventsError());
      emit(EventsReady(events: []));
      return;
    }

    final data = (response.data as List).cast<StringMap>();
    final events = data.map((e) => Event.fromMap(e)).toList();
    final imageEvents = events.map((e) {
      final index = events.indexOf(e);
      final imageurls = [...DummyData.eventImageUrls];
      imageurls.shuffle();
      return Event(
        id: e.id,
        name: e.name,
        imageUrl: imageurls[index % imageurls.length],
      );
    });
    _events.clear();
    _events.addAll(imageEvents);
    emit(EventsReady(events: _events));
  }
}
