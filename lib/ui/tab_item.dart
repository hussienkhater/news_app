import 'package:flutter/material.dart';
import 'package:news_app/models/sources_responses.dart';

class TabItem extends StatelessWidget {
  Sources source;
  bool isSelected;
  TabItem({required this.source, required this.isSelected, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: isSelected == true ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.green)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 4),
        child: Text(
          source.name ?? "",
          style:
              TextStyle(color: isSelected == true ? Colors.white : Colors.green,fontSize: 14),
        ),
      ),
    );
  }
}
