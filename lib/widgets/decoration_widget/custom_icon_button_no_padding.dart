import 'package:flutter/material.dart';

class CustomIconButtonNoPadding extends StatelessWidget {
  const CustomIconButtonNoPadding({
    Key? key,
    this.onIconPressed,
    required this.icon,
  }) : super(key: key);

 final Function()? onIconPressed;
 final Widget icon;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onIconPressed,
      icon: icon,
    );
  }
}
