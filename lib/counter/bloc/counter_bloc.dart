import 'package:bloc/bloc.dart';
import 'package:bloctutorial_2/counter/bloc/counter_event.dart';
import 'package:bloctutorial_2/counter/bloc/counter_states.dart';

class CounterBloc extends Bloc<CounterEvent, CounterStates> {
  CounterBloc() : super(CounterStates(0)) {
    on<IncrementEvent>((event, emit) {
      emit(CounterStates(state.value + 1));
    });
    on<DecrementEvent>((event, emit) {
      emit(CounterStates(state.value - 1));
    });
    on<ResetEvent>((event, emit) {
      emit(CounterStates(0));
    });
  }
}
