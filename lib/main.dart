import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Produk',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Product {
  final String name;
  final String image;
  final String description;

  Product({required this.name, required this.image, required this.description});
}

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final List<Product> products = [
    Product(
      name: 'Samsung Galaxy Z Fold 7',
      image: 'lib/assets/galaxy_z_fold_7.jpg',
      description:
          'Samsung Galaxy Z Fold7 hadir dengan layar lipat besar berteknologi AMOLED 120 Hz dan kamera 200 MP, cocok untuk multitasking dan produktivitas. Desainnya premium tapi cukup mahal dan berat.',
    ),
    Product(
      name: 'iPhone 18',
      image: 'lib/assets/iphone_18.jpg',
      description:
          'iPhone 18 (konsep) tampil dengan bodi aluminium unibody berwarna cerah dan desain modern. Kelebihannya pada tampilan segar, bahan premium, dan performa iOS yang halus.',
    ),
    Product(
      name: 'Iphone 17',
      image: 'lib/assets/iphone_17.jpg',
      description:
          'iPhone 17 membawa layar Super Retina XDR, chip A19, dan kamera 48 MP. Ringan, cepat, dan tahan air, cocok untuk pengguna yang menginginkan ponsel elegan dengan performa tinggi.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Produk')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: SizedBox(
                width: 100,
                height: 80,
                child: Image.asset(
                  p.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color.fromARGB(255, 212, 132, 207),
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image),
                    ); // <- pastikan koma di akhir ekspresi widget
                  },
                ),
              ),
              title: Text(p.name),
              subtitle: Text(
                p.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      name: p.name,
                      imagePath: p.image,
                      description: p.description,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
