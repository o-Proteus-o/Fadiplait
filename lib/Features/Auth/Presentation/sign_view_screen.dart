import 'package:fadiplait/Features/Auth/Presentation/Widgets/sign_field_widget.dart';
import 'package:flutter/material.dart';

class SignViewScreen extends StatefulWidget {
  const SignViewScreen({super.key});

  @override
  State<SignViewScreen> createState() => _SignViewScreenState();
}

class _SignViewScreenState extends State<SignViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Image(image: AssetImage("assets/Logo/logofooter.png")),
            const Spacer(flex: 2),
            SignFieldWidget(),
            SizedBox(height: MediaQuery.sizeOf(context).height * .15),
            const Text("All rights reserved © 2025 Fadiplait"),
            const SizedBox(height: 5),
            const Text("Version 0.33.0"),
          ],
        ),
      ),
    );
  }
}
