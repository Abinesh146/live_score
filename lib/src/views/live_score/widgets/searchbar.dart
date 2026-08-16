import 'package:flutter/material.dart';

class Searchbar extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;

  const Searchbar({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText = 'Search..',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 2,
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textAlignVertical: TextAlignVertical.center,
        cursorColor: Colors.blueGrey,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 13,
        ),

        decoration: InputDecoration(

          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFFAAAAAA),
            fontSize: 13,
          ),

          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Colors.black,
            size: 26,
          ),

          filled: true,
          fillColor: Colors.white,


          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Color(0xFF9E9E9E),
              width: 2,
            ),
          ),


          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Color(0xFF777777),
              width: 2,
            ),
          ),


          contentPadding: const EdgeInsets.symmetric(
            vertical: 0,
            horizontal: 8,
          ),

          prefixIconConstraints: const BoxConstraints(
            minWidth: 48,
            minHeight: 45,
          ),
        ),
      ),
    );
  }
}