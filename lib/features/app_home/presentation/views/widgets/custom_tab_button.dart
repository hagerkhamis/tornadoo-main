import 'package:flutter/material.dart';

class CustomTabButton extends StatelessWidget {
  const CustomTabButton(
      {super.key,
      required this.label,
      required this.selected,
      this.color = Colors.yellow});
  final String label;
  final bool selected;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? color : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.black,
          fontSize: 15,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
