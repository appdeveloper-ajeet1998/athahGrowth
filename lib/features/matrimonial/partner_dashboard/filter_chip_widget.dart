import 'package:flutter/material.dart';

class FilterChipWidget extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const FilterChipWidget({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 250,
        ),
        margin: const EdgeInsets.only(
          right: 10,
        ),
        padding:
        const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
            colors: [
              Color(0xffD4AF37),
              Color(0xffF7D774),
            ],
          )
              : null,
          color: selected
              ? null
              : const Color(
            0xff1E1F25,
          ),
          borderRadius:
          BorderRadius.circular(30),
          border: Border.all(
            color: selected
                ? Colors.transparent
                : Colors.white12,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected
                ? Colors.black
                : Colors.white,
            fontWeight:
            FontWeight.w600,
          ),
        ),
      ),
    );
  }
}