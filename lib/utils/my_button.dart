import 'package:flutter/material.dart';

class itemKategori extends StatelessWidget {
  final String buttonText;
  final String icon;

  const itemKategori({Key? key, required this.buttonText, required this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle
          ),
          child: Center(
            child: Image.asset(
              icon,
              fit: BoxFit.cover,
            ),
          )
        ),
        SizedBox(height: 5),
        Text(
          buttonText,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500
          ),
        )
      ],
    );
  }
}
