import 'package:event_gallery/bloc/events/events_bloc.dart';
import 'package:event_gallery/bloc/gallery/gallery_bloc.dart';
import 'package:event_gallery/services/api_service.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

setupLocators() {
  locator.registerLazySingleton(() => ApiService());
  locator.registerLazySingleton(() => EventsBloc(locator()));
  locator.registerLazySingleton(() => GalleryBloc());
}
