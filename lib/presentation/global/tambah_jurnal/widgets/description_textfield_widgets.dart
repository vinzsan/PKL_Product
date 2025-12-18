import 'package:flutter/material.dart';

class DescriptionTextField extends StatelessWidget {
  final Function(String) onChanged;
  final int currentLength;
  final String? initialText;

  const DescriptionTextField({
    Key? key,
    required this.onChanged,
    required this.currentLength,
    this.initialText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: initialText != null
              ? TextEditingController(text: initialText)
              : null,
          onChanged: onChanged,
          maxLines: 5,
          maxLength: 150,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
          ),
          decoration: InputDecoration(
            hintText: 'Minimal Kata',
            hintStyle: TextStyle(
              color: Colors.grey[400],
              fontSize: 14,
            ),
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF004BFF)),
            ),
            contentPadding: const EdgeInsets.all(12),
            counterText: '',
          ),
        ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '$currentLength/150',
            style: TextStyle(
              color: currentLength == 0 ? Colors.grey[400] : Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}