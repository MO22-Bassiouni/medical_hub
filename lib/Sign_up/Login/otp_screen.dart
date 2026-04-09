import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../manager_dark/setings_states/seting_states.dart';

class NewPasswordScreen extends StatefulWidget {
  final String verificationId;
  const NewPasswordScreen({super.key, required this.verificationId});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  TextEditingController otpController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  bool isVerifying = false;

  Future<void> verifyOtpAndUpdatePassword(bool isArabic) async {
    if (otpController.text.isEmpty || newPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(isArabic ? "يرجى إدخال رمز التحقق وكلمة المرور الجديدة" : "Please enter OTP and new password")),
      );
      return;
    }

    setState(() {
      isVerifying = true;
    });

    try {
      // إنشاء credential باستخدام verificationId والـ OTP
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: widget.verificationId,
        smsCode: otpController.text.trim(),
      );

      // تسجيل الدخول بالـ OTP
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      // تحديث الباسورد
      await userCredential.user!.updatePassword(
        newPasswordController.text.trim(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isArabic ? "تم تحديث كلمة المرور بنجاح" : "Password updated successfully")),
        );
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isArabic ? "فشل تحديث كلمة المرور: ${e.message}" : (e.message ?? "Error updating password"))),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isVerifying = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isArabic = cubit.isArabic;

        return Scaffold(
          appBar: AppBar(
            title: Text(isArabic ? "تعيين كلمة مرور جديدة" : "New Password"),
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Text(
                    isArabic ? "أدخل رمز التحقق وكلمة المرور الجديدة" : "Enter OTP and New Password",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: TextField(
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: isArabic ? "أدخل رمز التحقق" : "Enter OTP",
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: TextField(
                      controller: newPasswordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: isArabic ? "أدخل كلمة المرور الجديدة" : "Enter new password",
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isVerifying ? null : () => verifyOtpAndUpdatePassword(isArabic),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: isVerifying
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(isArabic ? "تحديث كلمة المرور" : "Update Password", style: const TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
