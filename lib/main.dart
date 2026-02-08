import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do/bussines_logic_layer/task_cubit.dart';
import 'package:to_do/presentation_layer/home_page.dart';

void main() {
  runApp( ToDo());
}

class ToDo extends StatelessWidget {
  const ToDo({super.key});

  @override

    Widget build(BuildContext context) {
      return BlocProvider(
        create: (context) => TaskCubit(), // ✅ هنا المكان الصح
        child: MaterialApp(
          title: 'ToDo App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'Poppins', // اختياري
            primarySwatch: Colors.blue,
          ),
          home: HomePage(), // ✅ HomePage بدون BlocProvider
        ),
      );
    }
  }
