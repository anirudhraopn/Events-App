import 'package:event_gallery/bloc/auth/auth_bloc.dart';
import 'package:event_gallery/bloc/events/events_bloc.dart';
import 'package:event_gallery/bloc/events/events_state.dart';
import 'package:event_gallery/screens/events_gallery/events_gallery.dart';
import 'package:event_gallery/utils/app_colors.dart';
import 'package:event_gallery/utils/my_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Events App')),
      body: BlocListener<EventsBloc, EventsState>(
        listener: (context, state) {},

        child: BlocBuilder<EventsBloc, EventsState>(
          buildWhen: (previous, current) {
            return [EventsLoading, EventsReady].contains(current.runtimeType);
          },
          builder: (context, state) {
            if (state is EventsLoading) {
              return Center(child: CircularProgressIndicator.adaptive());
            }
            final stateNew = state as EventsReady;
            return ListView.builder(
              itemCount: state.events.length,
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
                          child: SizedBox(
                            child: Image.network(
                              event.imageUrl,
                              fit: BoxFit.cover,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                    if (loadingProgress
                                            ?.cumulativeBytesLoaded ==
                                        loadingProgress?.expectedTotalBytes) {
                                      return child;
                                    }
                                    return Icon(Icons.image);
                                  },
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            color: AppColors.primary,
                            child: Text(event.name),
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
