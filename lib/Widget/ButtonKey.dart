import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ButtonKey extends StatelessWidget {
  String text;
  Color ? color;
  final VoidCallback onClick;

  ButtonKey({
    super.key,
    required this.text,
    required this.color,
    required this.onClick,
  });



  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(33),

              ),
              backgroundColor: color ?? Colors.grey.shade400,
            ),
            onPressed: onClick, child: Text( text,style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),)),
      ),
    );
  }
}