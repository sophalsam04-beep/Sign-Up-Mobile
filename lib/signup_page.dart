import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import 'signup_bloc.dart';
import 'signup_event.dart';
import 'signup_state.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final firstnamecontroller = TextEditingController();
  final lastnamecontroller = TextEditingController();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SignupBloc>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Signup using Bloc",
          style: TextStyle(
            fontSize: 30,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: BlocConsumer<SignupBloc, SignupState>(
        listener: (context, state) {
          // check validated

          if (state is SignupSucces) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Sign up Succesful...!")));
          }

          if (state is SignupFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 44,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),
                  TextField(
                    controller: firstnamecontroller,
                    decoration: InputDecoration(
                      labelText: "First name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  TextField(
                    controller: lastnamecontroller,
                    decoration: InputDecoration(
                      labelText: "Last name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  TextField(
                    controller: emailcontroller,
                    decoration: InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  TextField(
                    controller: passwordcontroller,
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: () {
                        bloc.add(
                          SignupButtonPressed(
                            firstname: firstnamecontroller.text,
                            lastname: lastnamecontroller.text,
                            email: emailcontroller.text,
                            password: passwordcontroller.text,
                          ),
                        );
                      },

                      child: state is SignupLoading
                          ? const CircularProgressIndicator()
                          : const Text("Sign up"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
