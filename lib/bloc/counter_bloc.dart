import 'package:flutter_bloc/flutter_bloc.dart';

abstract class CountEvent {}

class DecrementCounter extends CountEvent {}

class IncrementCounter extends CountEvent {}

class CounterBloc extends Bloc<CountEvent, int> {
  CounterBloc() : super(0) {
    
    on<IncrementCounter>((event, emit) {
      emit(state + 1);
    });

    on<DecrementCounter>((event, emit) {
      emit(state - 1);
    });
  }
}
