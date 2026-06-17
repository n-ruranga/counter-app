import 'package:flutter/material.dart';
import 'package:app/bloc/counter_bloc.dart';
import 'package:app/cubit/counter_cubit.dart';
import 'package:app/ui/first.dart';
import 'package:app/ui/second.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=> CounterCubit()),
        BlocProvider(create: (context) => CounterBloc())
      ], 
      child:  MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const FirstScreen(),
        '/second': (context) => const SecondScreen(),
      },
    )
    );
  }
}