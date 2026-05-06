import 'package:flutter/material.dart';

class PaymentPage extends StatelessWidget {
  final String game, id, item;
  const PaymentPage({super.key, required this.game, required this.id, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: Center(
        child: Container(
          width: 320, padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(30)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, size: 80, color: Colors.green),
              const SizedBox(height: 15),
              const Text("PEMBAYARAN BERHASIL", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const Divider(height: 40, color: Colors.white24),
              _row("Game", game),
              _row("ID", id),
              _row("Item", item),
              const SizedBox(height: 30),
              ElevatedButton(onPressed: () => Navigator.popUntil(context, (r) => r.isFirst), child: const Text("KEMBALI")),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String l, String v) => Padding(padding: const EdgeInsets.symmetric(vertical: 5), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(color: Colors.grey)), Text(v, style: const TextStyle(color: Colors.white))]));
}