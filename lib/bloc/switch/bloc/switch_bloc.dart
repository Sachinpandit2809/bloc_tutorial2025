import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'switch_event.dart';
part 'switch_state.dart';

class SwitchBloc extends Bloc<SwitchEvent, SwitchState> {
  SwitchBloc() : super(SwitchState()) {
    on<EnableOrDesableNotification>(_enableOrDesableNotification);
    on<SliderEffect>(_sliderEffect);
  }
  void _enableOrDesableNotification(
      SwitchEvent event, Emitter<SwitchState> emit) {
    emit(state.copyWith(isSwitch: !state.isSwitch));
  }

  void _sliderEffect(SliderEffect event, Emitter<SwitchState> emit) {
    emit(state.copyWith(slider: event.slider));
  }
}
