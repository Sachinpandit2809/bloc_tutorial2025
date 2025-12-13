import 'package:equatable/equatable.dart';

abstract class ImagePickerEvent extends Equatable {
  const ImagePickerEvent();
  @override
  List<Object> get props => [];
}

class CamaraCapture extends ImagePickerEvent {}

class GallaryImageCapture extends ImagePickerEvent {}
