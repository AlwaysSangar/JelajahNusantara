import 'package:flutter/material.dart';

import '../../models/artikel_model.dart';

class DetailScreen extends StatelessWidget {
  final Artikel detailArtikel;
  const DetailScreen({super.key, required this.detailArtikel});

  @override
  Widget build(BuildContext context) {
    const baseUrl = 'https://api-pariwisata.rakryan.id';
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //image artikel
                Stack(
                  children: [
                    GestureDetector(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          "$baseUrl/${detailArtikel.image}",
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                        ),
                        child: IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              color: Color(0XFFD1A824),
                              size: 15,
                            )),
                      ),
                    )
                  ],
                ),
                //end image artikel
                //judul artikel
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      detailArtikel.title,
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Lihat Di Maps',
                      style: TextStyle(
                          fontSize: 12,
                          color: Color(0XFFD1A824),
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: Color(0XFFD1A824),
                      size: 15,
                    ),
                    SizedBox(width: 5),
                    Text(
                      '4.5 (355 Review)',
                      style: TextStyle(
                        fontSize: 11,
                      ),
                    )
                  ],
                ),
                //end judl artikel
                //deskripsi
                SizedBox(height: 10),
                Text(
                  detailArtikel.description,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 14,
                  ),
                ),
                //end deskripsi

                //informasi artikel
                SizedBox(height: 10),
                Text(
                  'Informsi Artikel',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color(0XFFD1A824),
                      child: Icon(
                        Icons.location_on_outlined,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      detailArtikel.title,
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    )
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color(0XFFD1A824),
                      child: Icon(
                        Icons.person_2_rounded,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      detailArtikel.name,
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    )
                  ],
                ),

                SizedBox(height: 10),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Color(0XFFD1A824),
                      child: Icon(
                        Icons.calendar_month_outlined,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      detailArtikel.date,
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    )
                  ],
                ),
                //end informasi artikel
              ],
            ),
          ),
        ),
      ),
    );
  }
}
