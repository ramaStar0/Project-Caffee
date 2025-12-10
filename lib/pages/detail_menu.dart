import 'package:flutter/material.dart';
import 'menu_model.dart';
import 'keranjang_menu.dart';

class DetailMenuPage extends StatelessWidget {
  final MenuItemModel menu;

  const DetailMenuPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    String getDescription(String title) {
      switch (title) {
        case "Burger":
          return "Burger lezat dengan roti lembut, daging sapi juicy, keju meleleh, dan sayuran segar.";
        case "Mie Goreng":
          return "Mie goreng spesial dengan bumbu khas, telur, sayuran, dan rasa gurih yang menggoda.";
        case "Cappuccino":
          return "cappuccino, memberikan rasa kopi yang kuat dan intens.";  
        default:
          return "Menu spesial dengan bahan berkualitas dan rasa terbaik.";
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(menu.title),
        centerTitle: true,
        backgroundColor: const Color(0xff7a001f), 
        foregroundColor: Colors.white,           
      ),
       body: SingleChildScrollView(   // ✅ FIX OVERFLOW
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(menu.image, height: 200),
              const SizedBox(height: 20),

              Text(
                menu.title,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                menu.price,
                style: const TextStyle(fontSize: 20, color: Colors.redAccent),
              ),

              const SizedBox(height: 15),

              const Text(
                "Deskripsi:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text(getDescription(menu.title)),

              const SizedBox(height: 15),

              const Text(
                "Detail Menu:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text("• Bahan segar pilihan"),
              const Text("• Dimasak setelah dipesan"),
              const Text("• Rasa dijamin enak"),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    KeranjangMenu.items.add(menu);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Ditambahkan ke keranjang")),
                    );
                  },
                  child: const Text("Tambahkan ke Keranjang"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
