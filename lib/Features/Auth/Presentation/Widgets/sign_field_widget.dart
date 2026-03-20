import 'package:fadiplait/Routes/app_routes.dart';
import 'package:fadiplait/Shared/Widgets/google_sign_widget.dart';
import 'package:fadiplait/Shared/Widgets/number_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignFieldWidget extends StatefulWidget {
  const SignFieldWidget({super.key});

  @override
  State<SignFieldWidget> createState() => _SignFieldWidgetState();
}

class _SignFieldWidgetState extends State<SignFieldWidget> {
  bool isLoading = false;
  final TextEditingController _emailController = TextEditingController();
  // final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              NameFieldWidget(
                fullNameController: _fullNameController,
                onSaved: (value) {},
              ),
              const SizedBox(height: 15),
              EmailFieldWidget(
                emailController: _emailController,
                onSaved: (value) {},
              ),
              const SizedBox(height: 15),
              NumberFieldWidget(
                controller: _numberController,
                onSaved: (value) {},
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: isLoading
                    ? null
                    : () async {
                        if (!formKey.currentState!.validate()) return;
                        setState(() => isLoading = true);
                        await Future.delayed(const Duration(seconds: 2));
                        Get.offNamed(AppRoutes.home);
                        setState(() => isLoading = false);
                      },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: isLoading
                      ? BoxDecoration(
                          border: Border.all(color: Colors.grey.shade700),
                          borderRadius: BorderRadius.circular(18),
                        )
                      : BoxDecoration(
                          // border: Border.all(color: Colors.grey.shade400),
                          color: const Color(0xff004C9C),
                          borderRadius: BorderRadius.circular(18),
                        ),
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: isLoading
                          ? Row(
                              key: const ValueKey("loading"),
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.grey[700],
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "Verifying...",
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            )
                          : const Text(
                              "Verify",
                              key: ValueKey("text"),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'OR WITH GOOGLE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 20),
              GoogleSignWidget(onGoogleTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

class EmailFieldWidget extends StatelessWidget {
  const EmailFieldWidget({
    super.key,
    required TextEditingController emailController,
    required this.onSaved,
  }) : _emailController = emailController;

  final TextEditingController _emailController;
  final void Function(String?)? onSaved;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _emailController,
      onSaved: onSaved,
      validator: (val) {
        if (val == null || val.trim().isEmpty) {
          return 'Email is required';
        }
        if (!val.contains('@') || !val.contains('.')) {
          return 'Enter a valid email address';
        }
        return null;
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xff004C9C)),
        ),
        hintText: "Your Email",
        hintStyle: const TextStyle(color: Colors.grey),
      ),
    );
  }
}

class NameFieldWidget extends StatelessWidget {
  const NameFieldWidget({
    super.key,
    required TextEditingController fullNameController,
    this.onSaved,
  }) : _fullNameController = fullNameController;

  final TextEditingController _fullNameController;
  final void Function(String?)? onSaved;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _fullNameController,
      onSaved: onSaved,
      validator: (value) {
        if (value == null || value.isEmpty || value.length < 3) {
          return "Please enter your full name";
        }
        return null;
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xff004C9C)),
        ),
        hintText: "Your Full Name",
        hintStyle: const TextStyle(color: Colors.grey),
      ),
    );
  }
}
