import 'package:flutter/material.dart';

class DescriptionView extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final int minWords;
  final bool readOnly;
  final ValueChanged<String>? onChanged;

  const DescriptionView({
    super.key,
    required this.controller,
    required this.label,
    this.minWords = 1,
    this.readOnly = false,
    this.onChanged,
  });

  @override
  State<DescriptionView> createState() => _DescriptionViewState();
}

class _DescriptionViewState extends State<DescriptionView> {
  int _currentWordCount = 0;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
    _currentWordCount = _countWords(widget.controller.text);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  int _countWords(String text) {
    if (text.trim().isEmpty) return 0;
    return text.trim().split(RegExp(r'\s+')).length;
  }

  void _onTextChanged() {
    final count = _countWords(widget.controller.text);
    setState(() => _currentWordCount = count);
    widget.onChanged?.call(widget.controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          readOnly: widget.readOnly,
          maxLines: 5,
          decoration: InputDecoration(
            hintText: '',
            contentPadding: const EdgeInsets.all(12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.blue.shade200),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Minimal Kata',
              style: TextStyle(color: Colors.grey.shade400),
            ),
            Text(
              '$_currentWordCount/${widget.minWords == 0 ? 150 : widget.minWords}',
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ],
        ),
      ],
    );
  }
}