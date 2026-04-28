import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mwdical_hub/Core/TEXT_FIELD/texst_field.dart';
import 'package:mwdical_hub/Sign_up/Login/login.dart';
import 'package:mwdical_hub/app_colors/app_colors.dart';
import '../FireBase/servces/auth_servces.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import '../home_escren/home_escren.dart';

class Signup extends StatelessWidget {
  Signup({super.key});

  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  final RegExp emailRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        final bool isArabic = cubit.isArabic;

        return Scaffold(
          backgroundColor: Color(0xFF0A1931),
          appBar: AppBar(
            backgroundColor: Color(0xFF0A1931),
            elevation: 0,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
            ),
          ),
          body: SafeArea(
            child: Form(
              key: formkey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        "assets/esplash_escren/LOGO.png",
                        width: 200,
                        height: 200,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 0),
                      decoration: BoxDecoration(
                        color: Color(0xFFD6E2ED),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 40),
                              child: Text(
                                isArabic ? "إنشاء حساب" : "Sign up",
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                  color: appcolors.box_texst(context),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: text_field(
                              controller: nameController,
                              hint: isArabic ? "الاسم" : "Name",
                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return isArabic
                                      ? 'الاسم مطلوب'
                                      : 'Name is required';
                                }
                                return null;
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: text_field(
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
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: text_field(
                              controller: passwordController,
                              hint: isArabic ? "كلمة المرور" : "Password",
                              pasword: true,
                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return isArabic
                                      ? 'كلمة المرور مطلوبة'
                                      : 'Password is required';
                                }
                                if (val.length < 6) {
                                  return isArabic
                                      ? 'يجب أن تكون كلمة المرور 6 أحرف على الأقل'
                                      : 'Password must be at least 6 characters';
                                }
                                return null;
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: text_field(
                              controller: confirmController,
                              hint: isArabic
                                  ? "تأكيد كلمة المرور"
                                  : "Confirm Password",
                              pasword: true,
                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return isArabic
                                      ? 'تأكيد كلمة المرور مطلوب'
                                      : 'Confirm password is required';
                                }
                                if (val != passwordController.text) {
                                  return isArabic
                                      ? 'كلمات المرور غير متطابقة'
                                      : 'Passwords do not match';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.all(15),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF0A1931),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              onPressed: () async {
                                if (formkey.currentState!.validate()) {
                                  try {
                                    await AuthServices.createAccount(
                                      emailController.text.trim(),
                                      passwordController.text.trim(),
                                      nameController.text.trim(),
                                    );

                                    if (context.mounted) {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const home_escren(),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(content: Text(e.toString())),
                                      );
                                    }
                                  }
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 17,
                                ),
                                child: Text(
                                  isArabic ? "إنشاء حساب" : 'Sign up',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 30),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  isArabic
                                      ? "لديك حساب بالفعل؟"
                                      : "Already have an account?",
                                  style: TextStyle(
                                    color: appcolors.box_texst(context),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 18,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                InkWell(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const Login(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    isArabic ? "تسجيل الدخول" : "Login",
                                    style: TextStyle(
                                      color: Color(0xFF6B9BC3),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 19,
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
