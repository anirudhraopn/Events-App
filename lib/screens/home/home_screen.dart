import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_gallery/bloc/events/events_bloc.dart';
import 'package:event_gallery/bloc/events/events_event.dart';
import 'package:event_gallery/bloc/events/events_state.dart';
import 'package:event_gallery/screens/events_gallery/events_gallery.dart';
import 'package:event_gallery/utils/app_colors.dart';
import 'package:event_gallery/utils/my_navigator.dart';
import 'package:event_gallery/utils/util_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Events App')),
      body: BlocListener<EventsBloc, EventsState>(
        listener: (context, state) {
          if (state is EventsError) {
            UtilFunctions.showSnackBar(
              context,
              'Error: Failed to fetch events!',
            );
          }
        },

        child: BlocBuilder<EventsBloc, EventsState>(
          buildWhen: (previous, current) {
            return [EventsLoading, EventsReady].contains(current.runtimeType);
          },
          builder: (context, state) {
            if (state is EventsLoading) {
              return Center(child: CircularProgressIndicator.adaptive());
            }
            final stateNew = state as EventsReady;

            if (stateNew.events.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('No Events Found!'),
                    TextButton(
                      onPressed: () {
                        context.read<EventsBloc>().add(FetchEvent());
                      },
                      child: Text('Retry!'),
                    ),
                  ],
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(8),
              itemCount: state.events.length,
              separatorBuilder: (context, index) => SizedBox(height: 8),
              itemBuilder: (context, index) {
                final event = stateNew.events[index];
                return InkWell(
                  onTap: () {
                    MyNavigator.push(context, EventsGallery(event: event));
                  },
                  child: Card(
                    child: Stack(
                      children: [
                        AspectRatio(
                          aspectRatio: 2,
                          child: Card(
                            margin: EdgeInsets.all(0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 5,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: UtilFunctions.removeDummyQuery(
                                  event.imageUrl,
                                ),
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                    Icon(Icons.image),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(8),
                                topRight: Radius.circular(8),
                              ),
                            ),
                            child: Text(
                              event.name,
                              style: TextStyle(color: AppColors.background),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
