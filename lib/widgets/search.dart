import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  const Search({super.key, required this.onSearch});
  final Function(String) onSearch;

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  bool isFocused = false;
  final controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xffCFCFCF),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 28,
            color: Color(0xff2C4939),
          ),

          const SizedBox(width: 10),

           Expanded(
            child: TextField(
              onChanged: (value) {
                widget.onSearch(value);
              },
              decoration: const InputDecoration(
                hintText: "Search for furniture",
                border: InputBorder.none,
              ),
            ),
          ),

          Container(
            width: 1.5,
            height: 25,
            color: const Color(0xffCFCFCF),
          ),

          const SizedBox(width: 10),

          const Icon(
            Icons.menu_outlined,
            size: 30,
            color: Color(0xff2C4939),
          ),
        ],
      ),
    );
  }
}
