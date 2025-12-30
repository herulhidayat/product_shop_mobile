import 'package:flutter/material.dart';

class CustomDropdownWidget<T> extends StatelessWidget {
  final String? titleText;
  final bool isRequired;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String? hintText;
  final String? Function(T? value)? validator;
  final AutovalidateMode? autovalidateMode;
  final FocusNode? focusNode;
  final bool? enabled;
  final Widget? icon;
  final TextStyle? titleTextStyle;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? disabledBorder;
  final Color? fillColor;
  final bool? filled;
  final bool isExpanded;
  final Color? dropdownColor;
  final double? menuMaxHeight;
  final VoidCallback? onTap;

  const CustomDropdownWidget({
    super.key,
    this.titleText,
    this.isRequired = false,
    required this.items,
    this.value,
    this.onChanged,
    this.hintText,
    this.validator,
    this.autovalidateMode,
    this.focusNode,
    this.enabled,
    this.icon,
    this.titleTextStyle,
    this.hintStyle,
    this.style,
    this.contentPadding,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.disabledBorder,
    this.fillColor,
    this.filled,
    this.isExpanded = true,
    this.dropdownColor,
    this.menuMaxHeight,
    this.onTap,
  });

  OutlineInputBorder _outlineInputBorder(BuildContext context, {Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(
        color: color ?? Theme.of(context).colorScheme.outline,
        width: 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder defaultBorder = _outlineInputBorder(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (titleText != null)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titleText ?? '',
                style: titleTextStyle ?? Theme.of(context).textTheme.bodyMedium,
              ),
              if (isRequired)
                Text(
                  '*',
                  style: (titleTextStyle ?? Theme.of(context).textTheme.bodyMedium)
                      ?.copyWith(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        if (titleText != null) const SizedBox(height: 8),
        DropdownButtonFormField<T>(
          value: value,
          focusNode: focusNode,
          autovalidateMode: autovalidateMode,
          validator: validator,
          items: items,
          onChanged: enabled == false ? null : onChanged,
          onTap: onTap,
          isExpanded: isExpanded,
          style: style,
          icon: icon ??
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Theme.of(context).colorScheme.onSurface,
              ),
          dropdownColor: dropdownColor,
          menuMaxHeight: menuMaxHeight,
          hint: hintText != null
              ? Text(
                  hintText!,
                  style: hintStyle ??
                      Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: Theme.of(context).hintColor),
                )
              : null,
          decoration: InputDecoration(
            contentPadding: contentPadding ??
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
            fillColor: fillColor,
            filled: filled,
            border: border ?? defaultBorder,
            enabledBorder: enabledBorder,
            focusedBorder: focusedBorder,
            disabledBorder: disabledBorder ?? defaultBorder,
          ),
        ),
      ],
    );
  }
}
