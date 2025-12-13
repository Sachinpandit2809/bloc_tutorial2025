import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/switch/bloc/switch_bloc.dart';

class SwitchExample extends StatefulWidget {
  const SwitchExample({super.key});

  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Switch Example"),
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("Notification Switch"),
              BlocBuilder<SwitchBloc, SwitchState>(
                buildWhen: (previous, current) =>
                    previous.isSwitch != current.isSwitch,
                builder: (context, state) {
                  debugPrint("build ");
                  return Switch(
                      value: state.isSwitch,
                      onChanged: (onChanged) {
                        context
                            .read<SwitchBloc>()
                            .add(EnableOrDesableNotification());
                      });
                },
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: BlocBuilder<SwitchBloc, SwitchState>(
              buildWhen: (previous, current) =>
                  previous.slider != current.slider,
              builder: (context, state) {
                return Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      // ignore: deprecated_member_use
                      color: Colors.red.withOpacity(state.slider),
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  height: 200,
                );
              },
            ),
          ),
          BlocBuilder<SwitchBloc, SwitchState>(
            builder: (context, state) {
              return Slider(
                  value: state.slider,
                  onChanged: (onChanged) {
                    context
                        .read<SwitchBloc>()
                        .add(SliderEffect(slider: onChanged));
                  });
            },
          )
        ],
      ),
    );
  }
}
