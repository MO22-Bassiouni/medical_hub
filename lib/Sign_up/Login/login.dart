import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Core/TEXT_FIELD/texst_field.dart';
import '../../app_colors/app_colors.dart';
import '../../home_escren/home_escren.dart';
import '../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../manager_dark/setings_states/seting_states.dart';
import '../Sign_up.dart';
import 'otp_screen.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool rememberMe = true;
  bool isLoading = false;

  final RegExp emailRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  String formatEgyptianNumber(String input) {
    String phone = input.trim();
    phone = phone.replaceAll(RegExp(r'\s+|-'), '');
    if (phone.startsWith('+')) return phone;
    if (phone.startsWith('0')) phone = phone.substring(1);
    return '+20$phone';
  }

  Future<void> loginUser(bool isArabic) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      String userName = userCredential.user?.displayName ?? (isArabic ? "مستخدم" : "User");

      if (!mounted) return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text(isArabic ? "مرحباً 🎉" : "Welcome 🎉"),
          content: Text(isArabic ? "مرحباً بعودتك يا $userName!" : "Welcome back $userName!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const home_escren()),
                );
              },
              child: Text(isArabic ? "استمرار" : "Continue"),
            ),
          ],
        ),
      );
    } on FirebaseAuthException catch (e) {
      String message;
      if (isArabic) {
        switch (e.code) {
          case 'user-not-found': message = "لا يوجد مستخدم بهذا البريد"; break;
          case 'wrong-password': message = "كلمة المرور غير صحيحة"; break;
          case 'invalid-email': message = "تنسيق البريد غير صحيح"; break;
          case 'invalid-credential': message = "البريد أو كلمة المرور غير صحيحة"; break;
          case 'user-disabled': message = "تم تعطيل هذا الحساب"; break;
          case 'too-many-requests': message = "محاولات كثيرة، حاول لاحقاً"; break;
          default: message = "فشل تسجيل الدخول";
        }
      } else {
        message = e.message ?? "Login failed";
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        final bool isArabic = cubit.isArabic;

        return Scaffold(
          backgroundColor: appcolors.boxicons(context),
          appBar: AppBar(
            backgroundColor: appcolors.boxicons(context),
            elevation: 0,
            leading: IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Signup()));
              },
              icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        "assets/esplash_escren/LOGO.png",
                        width: 180,
                        height: 180,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 20),
                          Center(
                            child: Text(
                              isArabic ? "تسجيل الدخول" : "Login",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: appcolors.box_texst(context),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          text_field(
                            controller: emailController,
                            hint: isArabic ? "البريد الإلكتروني" : "Email",
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return isArabic ? 'البريد الإلكتروني مطلوب' : 'Email is required';
                              }
                              if (!emailRegExp.hasMatch(val)) {
                                return isArabic ? 'تنسيق البريد غير صحيح' : 'Invalid email format';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          text_field(
                            controller: passwordController,
                            hint: isArabic ? "كلمة المرور" : "Password",
                            pasword: true,
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return isArabic ? 'كلمة المرور مطلوبة' : 'Password is required';
                              }
                              return null;
                            },
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Checkbox(
                                    value: rememberMe,
                                    onChanged: (value) => setState(() => rememberMe = value ?? false),
                                    activeColor: appcolors.box_texstsacnd(context),
                                  ),
                                  Text(
                                    isArabic ? "تذكرني" : "Remember me",
                                    style: TextStyle(color: appcolors.box_texst(context)),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: () {}, // دالة استعادة كلمة المرور
                                child: Text(
                                  isArabic ? "نسيت كلمة المرور؟" : "Forget password?",
                                  style: TextStyle(color: appcolors.box_texst(context)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: appcolors.box_texst(context),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                            onPressed: isLoading ? null : () => loginUser(isArabic),
                            child: isLoading
                                ? const CircularProgressIndicator(color: Colors.white)
                                : Text(
                                    isArabic ? "دخول" : "Login",
                                    style: const TextStyle(fontSize: 20, color: Colors.white),
                                  ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                isArabic ? "ليس لديك حساب؟ " : "Don't have an account? ",
                                style: TextStyle(color: appcolors.box_texst(context)),
                              ),
                              InkWell(
                                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Signup())),
                                child: Text(
                                  isArabic ? "إنشاء حساب" : "Sign up",
                                  style: TextStyle(
                                    color: appcolors.box_texst(context),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
