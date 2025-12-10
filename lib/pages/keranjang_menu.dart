import 'package:flutter/material.dart';
import 'menu_model.dart';

class KeranjangMenu extends StatefulWidget {
  static List<MenuItemModel> items = [];

  const KeranjangMenu({super.key});

  @override
  State<KeranjangMenu> createState() => _KeranjangMenuState();
}

class _KeranjangMenuState extends State<KeranjangMenu> {

  int hitungTotalHarga() {
    int total = 0;
    for (var item in KeranjangMenu.items) {
      total += item.hargaAsli * item.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang Saya")),
      
      body: KeranjangMenu.items.isEmpty
          ? const Center(
              child: Text(
                "Keranjang masih kosong!",
                style: TextStyle(fontSize: 18),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: KeranjangMenu.items.length,
                    itemBuilder: (context, index) {
                      final item = KeranjangMenu.items[index];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          leading: Image.asset(item.image, width: 50),
                          title: Text(item.title),
                          subtitle: Text("Rp ${item.hargaAsli * item.quantity}"),
                          
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  setState(() {
                                    if (item.quantity > 1) {
                                      item.quantity--;
                                    }
                                  });
                                },
                              ),

                              Text("${item.quantity}", style: const TextStyle(fontSize: 16)),

                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  setState(() {
                                    item.quantity++;
                                  });
                                },
                              ),

                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  setState(() {
                                    KeranjangMenu.items.removeAt(index);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                
                //  bagian total jeng bagian beli
                
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Total: Rp ${hitungTotalHarga()}",
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text("Pesanan Sudah Kami Terima"),
                                content: const Text("Terima Kasih Sudah order!"),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      setState(() {
                                        KeranjangMenu.items.clear();
                                      });
                                      Navigator.pop(context);
                                    },
                                    child: const Text("OK"),
                                  )
                                ],
                              ),
                            );
                          },
                          child: const Text("Beli Sekarang", style: TextStyle(fontSize: 18)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
