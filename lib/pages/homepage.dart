import 'package:boshlanish10aprel/widgets/button_new_tranzaction.dart';
import 'package:boshlanish10aprel/widgets/mini_container.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),
      body: SafeArea(
        child: Column(
          children: [
            topCard(),
            emptyCenter(),
            ButtonNewTranzaction(),
                     ],
        ),
      ),
    );
  }

  Widget topCard() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xFF2E2E5E),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Umumiy balans", style: TextStyle(color: Colors.white38)),
          SizedBox(height: 10),
          Text(
            "0 so'm",
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MiniContainer(
                title: "Daromad",
                amount: "so'm",
                color: Colors.green,
                icon: Icons.arrow_upward,
              ),
              MiniContainer(
                title: "Xarajat",
                amount: "0 so'm",
                color: Colors.red,
                icon: Icons.arrow_downward,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget emptyCenter() => Expanded(
    child: Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.receipt_long, size: 80, color: Colors.grey),
        SizedBox(height: 10,),
        Text(
          "Hali tranzaksiya yo'q",
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height:5,),
        Text(
          "Qo'shish uchun pastdagi tugmani bosing",
          style: TextStyle(
            color: Colors.grey,

          ),
        ),
      ],
    ),
  );

}
