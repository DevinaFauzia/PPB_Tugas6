import 'package:flutter/material.dart';
import '../model/wisata.dart';
import '../screen/DetailPage.dart';

class TampilanGrid extends StatelessWidget {
  const TampilanGrid({super.key});

  @override
  Widget build(BuildContext context) {
    var wisata = Wisata();
    return Scaffold(
      body: GridView.builder(
        itemCount: wisata.data.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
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
              child: Column(
                children: [
                  Expanded(
                    child: Image.network(
                      item['gambar']!,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) =>
                          Image.asset(item['gambar']!, fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(item['nama']!),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
