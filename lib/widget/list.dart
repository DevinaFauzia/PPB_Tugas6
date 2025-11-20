import 'package:flutter/material.dart';
import '../model/wisata.dart';
import '../screen/DetailPage.dart';

class TampilanList extends StatelessWidget {
  const TampilanList({super.key});

  @override
  Widget build(BuildContext context) {
    var wisata = Wisata();
    return Scaffold(
      body: ListView.builder(
        itemCount: wisata.data.length,
        itemBuilder: (context, index) {
          var item = wisata.data[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(
                    nama: item['nama']!,
                    gambar: item['gambar']!,
                    deskripsi: item['deskripsi']!,
                  ),
                ),
              );
            },
            child: Card(
              child: ListTile(
                leading: Image.network(
                  item['gambar']!,
                  fit: BoxFit.cover,
                  height: 100,
                  width: 100,
                  errorBuilder: (c, e, s) =>
                      Image.asset(item['gambar']!, fit: BoxFit.cover),
                ),
                title: Text(item['nama']!),
              ),
            ),
          );
        },
      ),
    );
  }
}
