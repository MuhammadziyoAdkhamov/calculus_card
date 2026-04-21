import 'package:flutter/material.dart';

class ButtonNewTranzaction extends StatelessWidget {
  const ButtonNewTranzaction({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        height: 65,
        width: width * 0.5,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF2E2E5E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(20),
            ),
          ),
          onPressed: () {
            showModalBottomSheet(
              backgroundColor: Colors.white,
              isScrollControlled: true,
              context: context,
              builder: (context) {
                return Container(
                  padding: EdgeInsets.all(16),
                  width: width * 0.98,
                  height: height * 0.65,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          height: 5,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          "Yangi tranzksiya",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      sheettext(),
                      SizedBox(height: 10),
                      textformfield(),
                      SizedBox(height: 10),
                      sheettext(text: "Kategoriya"),
                      category(),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: sheettext(text: "Izoh (Ixtiyoriy)"),
                      ),
                      textformfield(icon: Icons.menu, hinttext: "kiyim oldim"),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          daromadXarajatButtons(
                            context,
                            color: Colors.green.shade400,
                          ),
                          daromadXarajatButtons(
                            context,
                            text: "Xarajat",
                            icon: Icons.arrow_downward,
                            color: Colors.red.shade400,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
          child: Row(
            children: [
              Icon(Icons.add, color: Colors.white, size: 15),
              Text(
                "Yangi tranzksiya",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget textformfield({
    IconData icon = Icons.attach_money,
    String hinttext = "2000000",
  }) {
    return TextFormField(
      decoration: InputDecoration(
        fillColor: Colors.grey.shade200,
        filled: true,
        hintText: hinttext,
        hintStyle: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade700,
        ),
        prefixIcon: Icon(icon, color: Colors.black),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget sheettext({String text = "Summa (so'm)"}) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.grey,
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget categoryChip({
    IconData icon = Icons.car_crash,
    String labeltext = "Ovqat",
  }) {
    return Chip(
      backgroundColor: Colors.grey.shade100,
      side: BorderSide.none,
      label: Text(labeltext, style: TextStyle(fontWeight: FontWeight.bold)),
      avatar: Icon(icon),
    );
  }

  Widget category() {
    return Wrap(
      spacing: 8,
      children: [
        categoryChip(icon: Icons.restaurant),
        categoryChip(icon: Icons.directions_bus, labeltext: "Transport"),
        categoryChip(icon: Icons.work, labeltext: "Oylik"),
        categoryChip(icon: Icons.local_taxi_sharp, labeltext: "Taksi"),
        categoryChip(icon: Icons.star, labeltext: "Maxsus"),
      ],
    );
  }

  Widget daromadXarajatButtons(
    BuildContext context, {
    Color color = Colors.green,
    String text = "Daromad",
    IconData icon = Icons.arrow_upward,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton.icon(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 55),
            elevation: 0,
            padding: EdgeInsets.symmetric(vertical: 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
            backgroundColor: color,
            foregroundColor: Colors.white,
          ),
          label: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon),
              SizedBox(width: 18),
              Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
