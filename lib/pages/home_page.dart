import 'package:flutter/material.dart';
import 'menu_model.dart';
import 'detail_menu.dart';
import 'keranjang_menu.dart';
import 'login_cafee.dart';
import '../service/auth_service.dart';
import 'profile_pengguna.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu Cafee"),
        centerTitle: true,
        backgroundColor: const Color(0xff7a001f),
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const KeranjangMenu()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService().logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginCafee()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),
        ],
      ),

      
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/images/cafe.jpg"), 
            fit: BoxFit.cover,
          ),
        ),

        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              "Menu",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            const SizedBox(height: 10),

            menuItem(
              context,
              MenuItemModel(
                title: "Burger",
                price: "Rp 20.000",
                image: "lib/images/burger.jpg",
                hargaAsli: 20000,
              ),
            ),

            menuItem(
              context,
              MenuItemModel(
                title: "Mie Goreng",
                price: "Rp 7.000",
                image: "lib/images/mie goreng.jpg",
                hargaAsli: 7000,
              ),
            ),

            menuItem(
              context,
              MenuItemModel(
                title: "Cappuccino",
                price: "Rp 12.000",
                image: "lib/images/cappo.jpg",
                hargaAsli: 12000,
              ),
            ),
            menuItem(
              context,
              MenuItemModel(
                title: "Kentang",
                price: "Rp 10.000",
                image: "lib/images/kentang.jpg",
                hargaAsli: 10000,
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget menuItem(BuildContext context, MenuItemModel item) {
    return Card(
      color: Colors.white.withOpacity(0.9),
      child: ListTile(
        leading: Image.asset(item.image, width: 45),
        title: Text(item.title),
        subtitle: Text(item.price),
        trailing: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailMenuPage(menu: item),
              ),
            );
          },
          child: const Text("Add"),
        ),
      ),
    );
  }
}
