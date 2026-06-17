import 'package:app/bloc/counter_bloc.dart';
import 'package:app/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _counterBloc = BlocProvider.of<CounterBloc>(context);
    return Scaffold(
      appBar:  AppBar(
        backgroundColor: Colors.black,
        title: Text('BLoC Practice', style: TextStyle(
          color: Colors.white,
          fontSize: 30
        ),),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('The current counter value is'),
            BlocBuilder(
              bloc:_counterBloc ,
              builder: (context, state){
                return Text('$state', style: TextStyle(fontSize: 45.0),);
              }
              ),

          

            ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, '/second');
              }, 
              child: Text('Second screen'))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          _counterBloc.add(IncrementCounter());
        },
        child: Icon(Icons.add),
        ),
    );
  }
}