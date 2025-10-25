import 'package:flutter/material.dart';

class CustomTabsRow extends StatefulWidget {
  final List<TabItem> tabs;
  final Function(int)? onTap;

  const CustomTabsRow({super.key, required this.tabs, this.onTap});

  @override
  State<CustomTabsRow> createState() => _CustomTabsRowState();
}

class _CustomTabsRowState extends State<CustomTabsRow> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: widget.tabs.length,
        separatorBuilder: (_, __) => SizedBox(width: 12),
        itemBuilder: (context, index) {
          final tab = widget.tabs[index];
          final bool isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
              if (widget.onTap != null) widget.onTap!(index);
            },
            child: Container(
              width: 80,
              decoration: BoxDecoration(
                color: isSelected ? Color(0xFF0A400C) : Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              padding: EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.asset(tab.imagePath, height: 40, width: 40),
                  ),
                  SizedBox(height: 4),
                  Text(
                    tab.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class TabItem {
  final String imagePath;
  final String label;
  const TabItem({required this.imagePath, required this.label});
}
