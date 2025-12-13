import 'package:bloc_tutorial/bloc/counter/bloc/counter_bloc.dart';
import 'package:bloc_tutorial/bloc/counter/bloc/counter_event.dart';
import 'package:bloc_tutorial/bloc/counter/bloc/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter Screen"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BlocBuilder<CounterBloc, CounterState>(
              // buildWhen: (previous, current) => previous!=current,
              builder: (context, state) {
            return Center(
                child: Text(state.counter.toString(),
                    style: TextStyle(fontSize: 20)));
          }),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  context.read<CounterBloc>().add(IncreamentCounter());
                },
                child: Text("Increament"),
              ),
              ElevatedButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(DecreamentCounter());
                  },
                  child: Text("Decreament")),
            ],
          ),

          
          
        ],
      ),
    );
  }
}
