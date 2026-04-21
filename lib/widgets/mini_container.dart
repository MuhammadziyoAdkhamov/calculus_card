import 'package:flutter/material.dart';

class MiniContainer extends StatefulWidget {

  String title = "Daromad";
  String amount = "0 so'm";
  Color color = Colors.green;
  IconData icon = Icons.arrow_upward;

    MiniContainer({
    super.key,
    required this.title,
    required this.amount,
    required this.color,
    required this.icon,
  });

  @override
  State<MiniContainer> createState() => _MiniContainerState();
}

class _MiniContainerState extends State<MiniContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white12,
      ),
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: widget.color.withValues(alpha: 0.2),
            child: IconButton(
              color: widget.color,
              onPressed: () {},
              icon: Icon(widget.icon, color: widget.color, size: 20),
            ),
          ),
          SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.title, style: TextStyle(color: Colors.white54)),
              Text(widget.amount, style: TextStyle(color: widget.color)),
            ],
          ),
        ],
      ),
    );
  }
}
