import 'package:eko_igi/shared/widgets/spacers.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_text.dart';

class TextInputForm extends StatefulWidget {
  final TextEditingController controller;


  final String hint;
  final String? label;
  final Icon? prefixIcon;
  final Icon? suffixIcon;
  final FocusNode? focusNode;
  final double height, width, borderRadius;
  final int? maxWordLength;
  final TextInputType textInputType;
  final Function(String)? validate;
  final Function(String)? onSubmitted;
  final Color fillColor;
  final bool isPassword, enable;
  final Function()? onTap;
  final Function(String)? onChanged;
  final TextStyle? textStyle;
  final int? maxLines;
  const TextInputForm(
      {required this.controller,
        this.height = 48,
        this.onTap,
        this.label,
        this.enable = true,
        required this.validate,
        this.fillColor = const Color(0xffFFFFFF),
        this.width = double.maxFinite,
        this.isPassword = false,
        this.borderRadius = 10,
        this.hint = "",
        this.textInputType = TextInputType.text,
        this.prefixIcon,
        this.maxWordLength,
        Key? key,
        this.focusNode,
        this.suffixIcon,
        this.onSubmitted,
        this.maxLines,
        this.onChanged,
        this.textStyle})
      : super(key: key);

  @override
  State<TextInputForm> createState() => _TextInputFormState();
}

class _TextInputFormState extends State<TextInputForm> {
  bool secure = false;

  @override
  Widget build(BuildContext context) {
    // : widget.controller.text.isEmpty ? AppColor.bodyTextLight : AppColor.widget.focusNode.hasFocus
    // Theme.of(context).primaryColor = widget.focusNode.hasFocus ? Theme.of(context).primaryColor
    //     : widget.controller.text.isEmpty ? Colors.grey.shade200 : Colors.black ;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.label != null
            ? AppText(widget.label!, weight: FontWeight.w500, size: 16)
            : Container(),
        HeightSpacer(0.01),
        TextFormField(
          onTap: widget.onTap,
          autofocus: true,
          onChanged: widget.onChanged,
          style: GoogleFonts.poppins(
              color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
          obscureText: secure,
          enabled: widget.enable,
          controller: widget.controller,
          keyboardType: widget.textInputType,
          validator: (e) {
            return widget.validate == null ? null : widget.validate!(e!);
          },
          autovalidateMode: AutovalidateMode.disabled,
          onFieldSubmitted: widget.onSubmitted,
          maxLines: widget.maxLines ?? 1,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            isCollapsed: true,
            hintText: widget.hint,
            hintStyle: TextStyle(color: Colors.grey[700], fontSize: 14),
            isDense: false,
            filled: true,
            fillColor: widget.fillColor,
            suffixIcon: widget.isPassword
                ? InkWell(
                onTap: () {
                  setSecure();
                },
                child: icon())
                : widget.suffixIcon,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey, width: 0.1),
              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey, width: 0.1),
              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey, width: 1),
              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide:
              BorderSide(color: Theme.of(context).primaryColor, width: 1),
              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red, width: 1),
              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            ),
          ),
        ),
      ],
    );
  }

  setSecure() {
    setState(() {
      secure = !secure;
    });
  }

  Widget icon() {
    if (secure) {
      return Icon(
        Icons.visibility_outlined,
        color: Theme.of(context).primaryColor,
      );
    } else {
      return Icon(
        Icons.visibility_off_outlined,
        color: Theme.of(context).primaryColor,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.isPassword) {
      setState(() {
        secure = true;
      });
    }
  }
}