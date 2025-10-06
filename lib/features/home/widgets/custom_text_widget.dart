import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {super.key,
         this.maxlines,
         this.maxLength,
         this.hintText,
         this.controller,
        this.validator,
         this.KeyboardType,
        this.onChange,
         this.onFieldSubmitted,
      });
  final int? maxlines;
  final int? maxLength;
  final String? hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? KeyboardType;
  final void Function(String?)? onChange;
  final void Function(String)? onFieldSubmitted;




  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator:(Text){
        if(Text!.isEmpty){
          return ("this field is requird");
        }else
          return(null);
      } ,
      controller:controller,
      maxLines:maxlines ,
      maxLength: maxLength,
      keyboardType: KeyboardType,
      onChanged:onChange,
      onFieldSubmitted:onFieldSubmitted ,
      onTapUpOutside: (even){
        FocusScope.of(context).unfocus();
      },
      decoration:InputDecoration(
        hintText:hintText,
        contentPadding: EdgeInsets.symmetric(vertical: 50,horizontal: 20),
        hintStyle: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
        border:OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.r,),
            borderSide: BorderSide(color: Colors.black)
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.r),
          borderSide: BorderSide(color: Colors.white60,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.r),
          borderSide: BorderSide(color: Colors.blueGrey,
          ),
        ),
      ),
    );
  }
}