import 'package:demo_2/signup_page.dart';
import 'package:flutter/material.dart';
import 'signup_bloc.dart';
import 'signup_event.dart';
import 'signup_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';

void main(List<String> args) {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => SignupBloc(),
        child: SignupPage(),
      ),
    );
  }
}
