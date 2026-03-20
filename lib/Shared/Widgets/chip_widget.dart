import 'package:flutter/material.dart';

class MediaChipNav extends StatefulWidget {
  final String fixedLabel;
  final List<String> scrollableLabels;
  final ValueChanged<int> onChanged;

  const MediaChipNav({
    super.key,
    required this.fixedLabel,
    required this.scrollableLabels,
    required this.onChanged,
  });

  @override
  State<MediaChipNav> createState() => _MediaChipNavState();
}

class _MediaChipNavState extends State<MediaChipNav> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 45,
      padding: const EdgeInsets.only(left: 12),
      child: Row(
        children: [
          _chip(
            label: widget.fixedLabel,
            selected: selectedIndex == 0,
            onTap: () {
              setState(() => selectedIndex = 0);
              widget.onChanged(0);
            },
          ),
          Padding(
            padding: EdgeInsets.only(left: 5, right: 8, top: 8, bottom: 8),
            child: VerticalDivider(
              color: isDark ? Colors.white : Colors.black,
              thickness: 1.5,
              width: 1,
            ),
          ),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: widget.scrollableLabels.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final realIndex = index + 1;
                final isSelected = selectedIndex == realIndex;

                return _chip(
                  label: widget.scrollableLabels[index],
                  selected: isSelected,
                  onTap: () {
                    setState(() => selectedIndex = realIndex);
                    widget.onChanged(realIndex);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF2196F3)
              : Color(0xFF2E4C8C).withOpacity(.2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
