import 'package:flutter/material.dart';
import 'package:jelajah_nusantara/models/artikel_model.dart';
import '../screens/articles/detail_screen.dart';

class GridArtikelAll extends StatelessWidget {
  final List<Artikel> artikelList;
  const GridArtikelAll({super.key, required this.artikelList});

  @override
  Widget build(BuildContext context) {
    const baseUrl = 'http://api-pariwisata.rakryan.id';
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1,
      ),
      itemCount: artikelList.length,
      itemBuilder: (context, index) {
        final Artikel = artikelList[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(detailArtikel: Artikel),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //gambar artikel
              Expanded(
                child: Container(
                  height: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                        image: NetworkImage('$baseUrl/${Artikel.image}'),
                        fit: BoxFit.cover),
                  ),
                ),
              ),
              //end gambar artikel

              //judul artikel

              SizedBox(height: 5),
              Text(
                Artikel.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 14,
                overflow: TextOverflow.ellipsis,
              ),
              //end judul artikel

              //deskripsi artikel

              Text(
                Artikel.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                ),
              )
              //end deskripsi artikel
            ],
          ),
        );
      },
    );
  }
}
