class MenuItemModel {
  final String title;
  final String price; // format string Rp ..
  final String image;
  int quantity;
  int hargaAsli; // harga dalam bentuk angka

  MenuItemModel({
    required this.title,
    required this.price,
    required this.image,
    this.quantity = 1,
    required this.hargaAsli,
  });
}
