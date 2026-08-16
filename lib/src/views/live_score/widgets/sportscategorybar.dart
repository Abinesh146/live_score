import 'package:flutter/material.dart';

import '../../../models/category_model.dart';

class Sportscategorybar extends StatefulWidget {
  final int selectedindex;
  final ValueChanged<int>? onChnaged;
  const Sportscategorybar({super.key, this.onChnaged, this.selectedindex = 0});

  @override
  State<Sportscategorybar> createState() => _SportscategorybarState();
}

class _SportscategorybarState extends State<Sportscategorybar> {
  final List<SportCategory> sports = [
    SportCategory(name: 'FOOTBALL', image: 'assets/images/Foottball.png'),
    SportCategory(name: "CRICKET", image: 'assets/images/cricket.png'),
    SportCategory(name: 'HOCKEY', image: 'assets/images/hockey.png')
  ];
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      height: 50,
      width: double.infinity,
      color: const Color(0xFF172A4A),
      child: Row(
        children: List.generate(sports.length, (index) {
          final isSelected = widget.selectedindex == index;
          final sport = sports[index];
          return Expanded(
              child: GestureDetector(
            onTap: () {
              widget.onChnaged?.call(index);
            },
            child: Container(
              height: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color:
                    isSelected ? const Color(0xFF263A5C) : Colors.transparent,
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(
                      sport.image,
                      fit: BoxFit.contain,
                      width: 25,
                      height: 25,
                    ),
                  ),
                  Text(
                    sport.name,
                    style: textTheme.headlineSmall?.copyWith(
                        fontSize: 14,
                        color: isSelected ? Colors.yellowAccent : Colors.white,
                        fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),
          ));
        }),
      ),
    );
  }
}
