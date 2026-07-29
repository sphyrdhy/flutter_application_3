import 'package:flutter/material.dart';
import 'package:flutter_application_2/ui/produk_form.dart';
import 'package:flutter_application_2/ui/produk_detail.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({Key? key}) : super(key: key);

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Produk"),
        actions: [
          GestureDetector(
            // menampilkan icon store
            child: const Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Icon(Icons.store),
            ),
            // pada saat icon store di tap
            onTap: () async {
              // berpindah ke halaman ProdukForm
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProdukForm(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: const [
          // list 1
          ItemProduk(
            kodeProduk: "A001",
            namaProduk: "Kulkas",
            harga: 2500000,
          ),
          // list 2
          ItemProduk(
            kodeProduk: "A002",
            namaProduk: "TV",
            harga: 5000000,
          ),
          // list 3
          ItemProduk(
            kodeProduk: "A003",
            namaProduk: "Mesin Cuci",
            harga: 1500000,
          ),
           // list 4
          ItemProduk(
            kodeProduk: "A004",
            namaProduk: "Laptop",
            harga: 45500000,
          ),
           // list 5
          ItemProduk(
            kodeProduk: "A005",
            namaProduk: "Smartwatch",
            harga: 1500000,
          ),
        ],
      ),
    );
  }
}

class ItemProduk extends StatelessWidget {
  final String? kodeProduk;
  final String? namaProduk;
  final int? harga;

  // membuat constructor
  const ItemProduk({
    Key? key,
    this.kodeProduk,
    this.namaProduk,
    this.harga,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(namaProduk ?? ''),
          subtitle: Text(
            harga.toString(),
          ), // parsing dari int ke string
        ),
      ),
      onTap: () {
        // pindah ke halaman Produk Detail dan mengirim data
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}