import 'package:flutter/material.dart';
import 'package:untitled/themes/app_theme.dart';

class CustomFilterChips extends StatefulWidget {
  const CustomFilterChips({super.key});

  @override
  State<CustomFilterChips> createState() => _CustomFilterChipsState();
}

class _CustomFilterChipsState extends State<CustomFilterChips> {
  String selected = 'Cabbage and lettuce';

  final List<Map<String, dynamic>> filters = [
    {'label': 'Cabbage and lettuce', 'count': '(14)'},
    {'label': 'Onions and garlic', 'count': '(1)'},

    {'label': 'Potatoes and Yam', 'count': '(7)'},
    {'label': 'Cucumber and tomatoes', 'count': null},
    {'label': 'Pepper', 'count': null},
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      children: filters.map((filter) {
        final label = filter['label'];
        final count = filter['count'];
        return ChoiceChip(
          surfaceTintColor: Colors.white,
          elevation: 0,
          backgroundColor: Colors.white,
          disabledColor: Colors.white,
          side: BorderSide.none,
          showCheckmark: true,
          checkmarkColor: Color(0xFF6C0EE4),
          padding: EdgeInsets.all(7),
          shape: StadiumBorder(),
          selectedColor: Color(0xFFE2CBFF),

          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: selected == label
                      ? Color(0xFF6C0EE4)
                      : Color(0xFF9586A8),
                  // fontWeight: FontWeight.bold,
                ),
              ),
              if (count != null)
                Text(
                  count,
                  style: TextStyle(
                    color: selected == label
                        ? Color(0xFF6C0EE4)
                        : Color(0xFF9586A8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
          selected: selected == label,
          onSelected: (_) {
            setState(() {
              selected = label;
            });
          },
        );
      }).toList(),
    );
  }
}
