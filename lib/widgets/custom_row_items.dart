import 'package:flutter/material.dart';

import '../themes/app_theme.dart';

class CustomRowItems extends StatelessWidget {
  final String text;
  final Widget leading;
  final bool selected;
  final VoidCallback onChanged;

  const CustomRowItems({
    super.key,
    required this.text,
    required this.leading,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final Color activeColor = Color(0xFF7203FF);
    final Color inactiveColor = Color(0xFF9586A8);
    final Color iconColor = AppColor.primary;

    return GestureDetector(
      onTap: onChanged,
      child: Row(
        children: [
          leading,
          const SizedBox(width: 25),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: selected ? activeColor : inactiveColor,
                fontSize: 17,
              ),
            ),
          ),
          //  const SizedBox(width: 100),
          AnimatedSwitcher(
            transitionBuilder: (child, anim) {
              return ScaleTransition(
                scale: anim,
                child: FadeTransition(opacity: anim, child: child),
              );
            },
            duration: Duration(milliseconds: 250),
            child: selected
                ? Icon(
                    Icons.check,
                    key: const ValueKey('checked'),
                    color: activeColor,
                  )
                : const SizedBox(
                    key: ValueKey('unchecked'),
                    // width: 4,
                    // height: 4,
                  ),
          ),
        ],
      ),
    );
  }
}
