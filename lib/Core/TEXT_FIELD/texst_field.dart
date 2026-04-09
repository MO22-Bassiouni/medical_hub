import 'package:flutter/material.dart';
import '../../app_colors/app_colors.dart';

class text_field extends StatefulWidget {
  final String hint;
  final bool pasword;
  final String? Function(String?) validator;
  final TextEditingController controller;

  const text_field({
    super.key,
    required this.hint,
    this.pasword = false,
    required this.validator,
    required this.controller,
  });

  @override
  State<text_field> createState() => _text_fieldState();
}

class _text_fieldState extends State<text_field> {
  late bool Hiedpasword;

  @override
  void initState() {
    super.initState();
    Hiedpasword = widget.pasword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.pasword ? Hiedpasword : false,
      style: TextStyle(color: appcolors.texst(context)), // لون النص المكتوب
      keyboardType: widget.pasword
          ? TextInputType.visiblePassword
          : TextInputType.emailAddress,
      decoration: InputDecoration(
        // استخدام الألوان الجديدة وتمرير الـ context
        fillColor: appcolors.box_texstsacnd(context),
        filled: true,
        hintText: widget.hint,
        hintStyle: TextStyle(
          color: appcolors.texst(context).withOpacity(0.6), // لون نص التلميح
          fontWeight: FontWeight.w400,
          fontSize: 16, // تصغير الحجم قليلاً ليكون متناسقاً
        ),
        // إصلاح أقواس الـ BorderSide هنا
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: appcolors.boxicons(context)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: appcolors.boxicons(context)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: appcolors.boxicons(context), width: 2),
        ),
        suffixIcon: widget.pasword
            ? IconButton(
          onPressed: () {
            setState(() {
              Hiedpasword = !Hiedpasword;
            });
          },
          icon: Icon(
            Hiedpasword ? Icons.visibility_off : Icons.visibility,
            color: appcolors.boxicons(context),
          ),
        )
            : null,
      ),
    );
  }
}