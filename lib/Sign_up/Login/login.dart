import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Core/TEXT_FIELD/texst_field.dart';
import '../../app_colors/app_colors.dart';
import '../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../manager_dark/setings_states/seting_states.dart';
import '../Sign_up.dart';
import '../../home_escren/home_escren.dart';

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

  Future<void> loginUser(bool isArabic) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const home_escren()),
      );
    } on FirebaseAuthException catch (e) {
      String message;
      if (isArabic) {
        switch (e.code) {
          case 'user-not-found':
            message = "لا يوجد مستخدم بهذا البريد";
            break;
          case 'wrong-password':
            message = "كلمة المرور غير صحيحة";
            break;
          case 'invalid-email':
            message = "تنسيق البريد غير صحيح";
            break;
          case 'invalid-credential':
            message = "البريد أو كلمة المرور غير صحيحة";
            break;
          case 'user-disabled':
            message = "تم تعطيل هذا الحساب";
            break;
          case 'too-many-requests':
            message = "محاولات كثيرة، حاول لاحقاً";
            break;
          default:
            message = "فشل تسجيل الدخول";
        }
      } else {
        message = e.message ?? "Login failed";
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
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
          backgroundColor: const Color(0xFF0A1931),
          appBar: AppBar(
            backgroundColor: const Color(0xFF0A1931),
            elevation: 0,
            leading: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Signup()),
                );
              },
              icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),
                Image.asset(
                  "assets/esplash_escren/LOGO.png",
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 30,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFFD6E2ED),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Text(
                                isArabic ? "تسجيل الدخول" : "Login",
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A1931),
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                            text_field(
                              controller: emailController,
                              hint: isArabic ? "البريد الإلكتروني" : "Email",
                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return isArabic
                                      ? 'البريد الإلكتروني مطلوب'
                                      : 'Email is required';
                                }
                                if (!emailRegExp.hasMatch(val)) {
                                  return isArabic
                                      ? 'تنسيق البريد غير صحيح'
                                      : 'Invalid email format';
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
                                  return isArabic
                                      ? 'كلمة المرور مطلوبة'
                                      : 'Password is required';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Checkbox(
                                      value: rememberMe,
                                      onChanged: (value) => setState(
                                        () => rememberMe = value ?? false,
                                      ),
                                      activeColor: const Color(0xFF0A1931),
                                    ),
                                    Text(
                                      isArabic ? "تذكرني" : "Remember me",
                                      style: const TextStyle(
                                        color: Color(0xFF0A1931),
                                      ),
                                    ),
                                  ],
                                ),
                                TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    isArabic
                                        ? "نسيت كلمة المرور؟"
                                        : "Forget password?",
                                    style: const TextStyle(
                                      color: Color(0xFF0A1931),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0A1931),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 18,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              onPressed: isLoading
                                  ? null
                                  : () => loginUser(isArabic),
                              child: isLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text(
                                      isArabic ? "دخول" : "Login",
                                      style: const TextStyle(
                                        fontSize: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  isArabic
                                      ? "ليس لديك حساب؟ "
                                      : "Don't have an account? ",
                                  style: const TextStyle(
                                    color: Color(0xFF0A1931),
                                    fontSize: 18,
                                  ),
                                ),
                                InkWell(
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Signup(),
                                    ),
                                  ),
                                  child: const Text(
                                    "Sign up",
                                    style: TextStyle(
                                      color: Color(0xFF0A1931),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 19,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
