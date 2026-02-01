import 'package:flutter/material.dart';

class FilterChipBar extends StatelessWidget {
  final List<FilterChipItem> filters;
  final String selectedId;
  final void Function(String value) onSelected;

  const FilterChipBar({Key? key, required this.filters, required this.selectedId, required this.onSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              avatar: Icon(filter.icon, size: 18, color: selectedId == filter.id ? Colors.white : Colors.blueGrey),
              label: Text(filter.label),
              selected: selectedId == filter.id,
              selectedColor: Colors.blue,
              onSelected: (_) => onSelected(filter.id),
              backgroundColor: Colors.white,
              labelStyle: TextStyle(color: selectedId == filter.id ? Colors.white : Colors.black),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class FilterChipItem {
  final String id;
  final String label;
  final IconData icon;
  FilterChipItem({required this.id, required this.label, required this.icon});
}
