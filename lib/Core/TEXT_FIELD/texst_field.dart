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
      style: TextStyle(color: appcolors.texst(context)),
      keyboardType: widget.pasword
          ? TextInputType.visiblePassword
          : TextInputType.emailAddress,
      decoration: InputDecoration(
        fillColor: Color(0xFFB3CFE5),
        filled: true,
        hintText: widget.hint,
        hintStyle: TextStyle(
          color: appcolors.texst(context).withOpacity(0.6),
          fontWeight: FontWeight.w400,
          fontSize: 20,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xFFB3CFE5),),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xFFB3CFE5),),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xFFB3CFE5), width: 2),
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
            color: Color(0xFFA6A3A3),
          ),
        )
            : null,
      ),
    );
  }
}