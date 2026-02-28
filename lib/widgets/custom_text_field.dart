import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({this.onChanged,this.inputType ,this.hintText,this.obscureText=false});
  Function(String)? onChanged;
  String? hintText;

  TextInputType?inputType;
  bool? obscureText;
  @override
  Widget build(BuildContext context) {
    return  TextField(
      obscureText: obscureText!,

      keyboardType: inputType,
      onChanged:onChanged ,
      decoration: InputDecoration(
          hintText:hintText,
          helperStyle: TextStyle(
          ),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
              ),
            borderRadius: BorderRadius.circular(8)
          ),
          border: OutlineInputBorder(
              borderSide: BorderSide(
              ),
              borderRadius: BorderRadius.circular(8)
          )
      ),
    );
  }
}
