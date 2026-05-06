import 'package:flutter/material.dart';
import 'package:iyusssss_topup/models/game_model.dart';
import 'package:iyusssss_topup/pages/payment_page.dart';

class ItemSelectionPage extends StatefulWidget {
  final Game game;
  const ItemSelectionPage({super.key, required this.game});

  @override
  State<ItemSelectionPage> createState() => _ItemSelectionPageState();
}

class _ItemSelectionPageState extends State<ItemSelectionPage> {
  String? selectedItem;
  String selectedPrice = "";
  final idController = TextEditingController();
  final zoneController = TextEditingController();

  final List<Map<String, String>> diamondList = [
    {"amount": "5 Diamonds", "price": "Rp1.449"},
    {"amount": "10 Diamonds", "price": "Rp2.899"},
    {"amount": "50 Diamonds", "price": "Rp14.500"},
    {"amount": "100 Diamonds", "price": "Rp29.000"},
  ];

  void _showOrderPopup() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2C2C2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        title: const Text("Detail Pesanan", style: TextStyle(color: Colors.white), textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Total Pembayaran", style: TextStyle(color: Colors.grey, fontSize: 12)),
            Text(selectedPrice, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            const Divider(color: Colors.white24, height: 30),
            _rowItem("Item", selectedItem!),
            _rowItem("User ID", "${idController.text} (${zoneController.text})"),
            _rowItem("Metode", "DANA"),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(child: ElevatedButton(onPressed: () => Navigator.pop(context), style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text("Batal"))),
                const SizedBox(width: 10),
                Expanded(child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentPage(game: widget.game.name, id: idController.text, item: selectedItem!)));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text("Beli Sekarang"),
                )),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _rowItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: const TextStyle(color: Colors.grey)), Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8941C),
      appBar: AppBar(title: Text(widget.game.name), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildContainer("1. Masukkan User ID", Row(
              children: [
                Expanded(child: TextField(controller: idController, decoration: const InputDecoration(hintText: "ID", fillColor: Colors.white, filled: true))),
                const SizedBox(width: 10),
                Expanded(child: TextField(controller: zoneController, decoration: const InputDecoration(hintText: "Zone", fillColor: Colors.white, filled: true))),
              ],
            )),
            _buildContainer("2. Pilih Nominal", GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 2.5, crossAxisSpacing: 10, mainAxisSpacing: 10),
              itemCount: diamondList.length,
              itemBuilder: (context, index) {
                bool isSel = selectedItem == diamondList[index]['amount'];
                return InkWell(
                  onTap: () => setState(() { selectedItem = diamondList[index]['amount']; selectedPrice = diamondList[index]['price']!; }),
                  child: Container(
                    decoration: BoxDecoration(color: isSel ? Colors.orange : Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: isSel ? Colors.red : Colors.transparent)),
                    child: Center(child: Text("${diamondList[index]['amount']}\n${diamondList[index]['price']}", textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: Colors.black))),
                  ),
                );
              },
            )),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(15), color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(selectedPrice, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18)),
            ElevatedButton(onPressed: (selectedItem != null && idController.text.isNotEmpty) ? _showOrderPopup : null, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text("Konfirmasi")),
          ],
        ),
      ),
    );
  }

  Widget _buildContainer(String title, Widget child) {
    return Container(
      margin: const EdgeInsets.all(15), padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFFFFD54F), borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 15), child]),
    );
  }
}