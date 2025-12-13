import 'dart:io';

import 'package:bloc_tutorial/bloc/image_Picker/bloc/image_picker_bloc.dart';
import 'package:bloc_tutorial/bloc/image_Picker/bloc/image_picker_event.dart';
import 'package:bloc_tutorial/bloc/image_Picker/bloc/image_picker_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImagepickerScreen extends StatefulWidget {
  const ImagepickerScreen({super.key});

  @override
  State<ImagepickerScreen> createState() => _ImagepickerScreenState();
}

class _ImagepickerScreenState extends State<ImagepickerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image Picker")),
      body: BlocBuilder<ImagePickerBloc, ImagePickerState>(
        builder: (context, state) => state.file == null
            ? Center(
                child: CircleAvatar(
                  backgroundColor: Colors.amber,
                  radius: 25,
                  child: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text("Pick From "),
                            actions: [
                              IconButton(
                                onPressed: () {
                                  context.read<ImagePickerBloc>().add(
                                    CamaraCapture(),
                                  );
                                  Navigator.pop(context);
                                },
                                icon: Icon(Icons.camera_alt),
                              ),
                              IconButton(
                                onPressed: () {
                                  context.read<ImagePickerBloc>().add(
                                    GallaryImageCapture(),
                                  );
                                  Navigator.pop(context);
                                },
                                icon: Icon(Icons.store_mall_directory),
                              ),
                            ],
                          );
                        },
                      );
                      // context.read<ImagePickerBloc>().add(CamaraCapture());
                    },
                    icon: Icon(Icons.camera_alt),
                  ),
                ),
              )
            : Image.file(File(state.file!.path.toString())),
        // Container(height: 200, color: Colors.red),
      ),
    );
  }
}
