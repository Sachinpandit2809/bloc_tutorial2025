import 'package:bloc/bloc.dart';
import 'package:bloc_tutorial/bloc/image_Picker/bloc/image_picker_event.dart';
import 'package:bloc_tutorial/bloc/image_Picker/bloc/image_picker_state.dart';
import 'package:bloc_tutorial/utils/image_picker_utils.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {
  // adding dependencies of image_picker

  final ImagePickerUtils imagePickerUtils;
  // construction and variable such type of things happend here

  ImagePickerBloc(this.imagePickerUtils) : super(ImagePickerState()) {
    on<CamaraCapture>(_camaraCapture);
    on<GallaryImageCapture>(_gallaryImageCapture);

  }
  

  void _camaraCapture( CamaraCapture event,Emitter<ImagePickerState> emit) async {
   
    XFile? file = await imagePickerUtils.camaraCapture();
    emit(state.copyWith(file: file));
  }
  void _gallaryImageCapture( GallaryImageCapture event,Emitter<ImagePickerState> emit) async {
   
    XFile? file = await imagePickerUtils.pickImageFromGallary();
    emit(state.copyWith(file: file));
  }
}
