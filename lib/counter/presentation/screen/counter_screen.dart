import 'dart:math';

import 'package:bloctutorial_2/counter/bloc/counter_bloc.dart';
import 'package:bloctutorial_2/counter/bloc/counter_event.dart';
import 'package:bloctutorial_2/counter/bloc/counter_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counterBloc = BlocProvider.of<CounterBloc>(context);
    return Scaffold(
      body: Center(
        child: BlocBuilder<CounterBloc, CounterStates>(
          builder: (context, state) {
            return Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                for (int i = 0; i < state.value; i++)
                  Positioned(
                    left: Random().nextInt(200).toDouble(),
                    top: Random().nextInt(200).toDouble(),
                    child: SizedBox(
                      width: 100,
                      height: 100,
                      child: CircleAvatar(
                        backgroundColor:
                            Colors.primaries[Random().nextInt(
                              Colors.primaries.length,
                            )],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              counterBloc.add(IncrementEvent());
            },
            child: const Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: () {
              counterBloc.add(DecrementEvent());
            },
            child: const Icon(Icons.remove),
          ),
          FloatingActionButton(
            onPressed: () {
              counterBloc.add(ResetEvent());
            },
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
