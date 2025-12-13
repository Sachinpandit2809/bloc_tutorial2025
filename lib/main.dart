import 'package:bloc_tutorial/bloc/favourite_app/bloc/favourite_bloc.dart';
import 'package:bloc_tutorial/bloc/image_Picker/bloc/image_picker_bloc.dart';
import 'package:bloc_tutorial/bloc/switch/bloc/switch_bloc.dart';
import 'package:bloc_tutorial/bloc/todo/bloc/todo_bloc.dart';
import 'package:bloc_tutorial/ui/counter_screen.dart';
import 'package:bloc_tutorial/ui/favourite_app/favourite_app_screen.dart';
import 'package:bloc_tutorial/ui/favourite_app/repository/favourite_repository.dart';
import 'package:bloc_tutorial/ui/imagepicker_screen.dart';
import 'package:bloc_tutorial/ui/tudo_screen.dart';
import 'package:bloc_tutorial/utils/image_picker_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/counter/bloc/counter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CounterBloc>(create: (_) => CounterBloc()),
        BlocProvider<SwitchBloc>(create: (_) => SwitchBloc()),
        BlocProvider<ImagePickerBloc>(
          create: (_) => ImagePickerBloc(ImagePickerUtils()),
        ),
        BlocProvider<TodoBloc>(create: (context) => TodoBloc()),
        BlocProvider<FavouriteBloc>(
          create: (_) => FavouriteBloc(FavouriteRepository()),
        ),
      ],
      child: MaterialApp(
        title: 'bloc tutorial',
        theme: ThemeData(
          // brightness: Brightness.dark,
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: FavouriteAppScreen(),
      ),
    );
  }
}
