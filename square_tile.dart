import 'package:flutter/material.dart';

class SquareTile extends StatelessWidget {
  final String value;
  final VoidCallback onTap;

  const SquareTile({
    Key? key,
    required this.value,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: value == "X" ? Colors.blue : Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}
