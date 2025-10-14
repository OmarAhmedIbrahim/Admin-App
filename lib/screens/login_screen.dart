import 'package:admin_app/constants/spacers.dart';
import 'package:admin_app/screens/message_screen.dart';
import 'package:admin_app/software/firebase_helper.dart';
import 'package:admin_app/software/validator.dart';
import 'package:admin_app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:admin_app/constants/text_styles.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final formKey = GlobalKey<FormState>();
  String? emailAddress;
  String? password;
  bool loggedIn = false;
  bool isLoading = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        body: Center(
          child: Card(
            elevation: 10,
            child: Container(
              width: double.infinity, // Better responsiveness
              constraints: BoxConstraints(
                maxWidth: 400,
                maxHeight: 450,
              ), // Maximum width
              padding: EdgeInsets.all(midPadding),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(smallPadding),
                      child: Text(
                        "Admin Login",
                        style: TextStyles.largeText(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Text(
                      "Sign in to access the admin dashboard",
                      textAlign: TextAlign.center,
                      style: TextStyles.mediumText(color: Color(0xffaaa5a9)),
                    ),
                    Spacers.heightMediumSpace(), // Email field
                    Customtextfield(
                      controller: emailController,
                      onChanged: (value) {
                        emailAddress = value;
                      },
                      fieldName: "Email",
                      validator: Validator.emailValidator,
                    ),
                    Spacers.heightMediumSpace(), // Email field
                    // Password field
                    Customtextfield(
                      fieldName: "Password",
                      controller: passwordController,
                      onChanged: (value) {
                        password = value;
                      },
                      validator: Validator.passwordValidator,
                    ),

                    Spacers.heightMediumSpace(), // Email field
                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            // Ensure we have valid email and password withous spaces
                            final currentEmail = emailController.text.trim();
                            final currentPassword = passwordController.text
                                .trim();

                            setState(() {
                              isLoading = true;
                            });

                            try {
                              loggedIn = await loginUsingEmailPass(
                                emailAddress: currentEmail,
                                password: currentPassword,
                                context: context,
                              );

                              if (mounted) {
                                setState(() {
                                  isLoading = false;
                                });

                                if (loggedIn == true) {
                                  // Clear only after successful login
                                  emailController.clear();
                                  passwordController.clear();
                                  if (mounted) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Messagescreen(),
                                      ),
                                    );
                                  }
                                }
                              }
                            } catch (e) {
                              if (mounted) {
                                setState(() {
                                  isLoading = false;
                                });
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Login failed: ${e.toString()}',
                                      ),
                                    ),
                                  );
                                }
                              }
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          elevation: 10,
                          minimumSize: Size(double.infinity, 50), // Full width
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Sign In",
                          style: TextStyles.mediumText(color: Colors.white),
                        ),
                      ),
                    ),
                    Spacers.heightMediumSpace(), // Email field
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
