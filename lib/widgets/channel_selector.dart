import 'package:flutter/material.dart';

class ChannelSelector extends StatelessWidget {
  final List<Map<String,dynamic>> channels;
  final String selected;
  final Function(String id) onChannelSelected;

  const ChannelSelector({Key? key, required this.channels, required this.selected, required this.onChannelSelected}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: channels.map((chan) {
          final unread = chan['unread']??0;
          final selectedChip = selected == chan['id'];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(chan['label']),
                  if (unread > 0) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$unread',
                        style: const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    )
                  ],
                ],
              ),
              selected: selectedChip,
              selectedColor: Colors.blue,
              labelStyle: TextStyle(color: selectedChip ? Colors.white : Colors.black),
              onSelected: (_) => onChannelSelected(chan['id']),
              backgroundColor: Colors.white,
            ),
          );
        }).toList(),
      ),
    );
  }
}
