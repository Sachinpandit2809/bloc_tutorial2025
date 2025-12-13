part of 'switch_bloc.dart';

abstract class SwitchEvent extends Equatable {
  const SwitchEvent();

  @override
  List<Object> get props => [];
}

class EnableOrDesableNotification extends SwitchEvent {}

// ignore: must_be_immutable
class SliderEffect extends SwitchEvent {
  double slider;
  SliderEffect({required this.slider});
  @override
  List<Object> get props => [slider];

}
