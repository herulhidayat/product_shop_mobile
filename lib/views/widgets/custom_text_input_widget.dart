import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextInputWidget extends StatelessWidget {
  final String? titleText;
  final Function(String value)? onChanged;
  final String? hintText;
  final AutovalidateMode? autoValidateMode;
  final bool? isRequired;
  final bool? obscureText;
  final TextEditingController? controller;
  final String? Function(String? value)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final bool? enabled;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final TextInputType? keyboardType;
  final Function()? onEditingComplete;
  final Function(String value)? onSubmitted;
  final Function()? onTap;
  final bool? readOnly;
  final String? helperText;
  final Widget? suffixIcon;
  final TextStyle? titleTextStyle;
  final TextStyle? hintTextStyle;
  final Widget? prefixIcon;
  final InputBorder? border;
  final InputBorder? disabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final Color? fillColor;
  final bool? filled;
  final EdgeInsets? contentPadding;
  final TextStyle? style;
  const CustomTextInputWidget({
    super.key,
    this.titleText,
    this.onChanged,
    this.hintText,
    this.autoValidateMode,
    this.isRequired = false,
    this.obscureText = false,
    this.controller,
    this.validator,
    this.inputFormatters,
    this.textInputAction,
    this.focusNode,
    this.enabled,
    this.maxLength,
    this.maxLines,
    this.minLines,
    this.keyboardType,
    this.onEditingComplete,
    this.onSubmitted,
    this.onTap,
    this.readOnly,
    this.helperText,
    this.suffixIcon,
    this.titleTextStyle,
    this.prefixIcon,
    this.hintTextStyle,
    this.border,
    this.disabledBorder,
    this.focusedBorder,
    this.enabledBorder,
    this.fillColor,
    this.filled,
    this.contentPadding,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (titleText != null)
              Text(
                titleText ?? "",
                style: titleTextStyle ?? Theme.of(context).textTheme.bodyMedium,
              ),
            if (isRequired == true)
              Text(
                '*',
                style:
                    (titleTextStyle ?? Theme.of(context).textTheme.bodyMedium)
                        ?.copyWith(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
        if (titleText != null) const SizedBox(height: 8),
        TextFormField(
          autovalidateMode: autoValidateMode,
          focusNode: focusNode,
          enabled: enabled,
          minLines: minLines,
          maxLines: maxLines,
          maxLength: maxLength,
          onTap: onTap,
          readOnly: readOnly ?? false,
          onEditingComplete: onEditingComplete,
          onFieldSubmitted: onSubmitted,
          obscureText: obscureText ?? false,
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          style: style,
          onChanged: onChanged,
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            contentPadding:
                contentPadding ??
                EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            counter: const SizedBox(),
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            hintText: hintText,
            helperText: helperText,
            hintStyle: hintTextStyle,
            fillColor: fillColor,
            filled: filled,
            border: border,
            enabledBorder: enabledBorder,
            focusedBorder: focusedBorder,
            disabledBorder:
                disabledBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
          ),
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus!.unfocus();
          },
        ),
      ],
    );
  }
}
