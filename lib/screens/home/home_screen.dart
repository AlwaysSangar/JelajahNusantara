import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import '../../models/artikel_model.dart';
import '../../widgets/grid_artikel_populer.dart';
import '../../controllers/artikel_controller.dart';
import '../../widgets/grid_artikel_all.dart';
import '../../service/artikel_service.dart';
import '../../screens/articles/from_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Artikel> artikelAll = [];
  List<Artikel> filteredArtikel = [];
  int page = 1;
  final int limit = 4;
  bool isLoading = false;
  bool hasMore = true;
  String username = "";
  File? profileImage;
  bool loadingProfile = true;

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadArtikel();
    loadLocalProfile();
  }

  Future<void> loadLocalProfile() async {
    final prefs = await SharedPreferences.getInstance();

    username = prefs.getString("username") ?? "ALLL";

    String? imgPath = prefs.getString("profile_image");
    if (imgPath != null && File(imgPath).existsSync()) {
      profileImage = File(imgPath);
    }

    setState(() => loadingProfile = false);
  }

  Future<void> loadArtikel() async {
    if (isLoading || !hasMore) return;

    setState(() => isLoading = true);

    try {
      final getArtikel = await ArtikelService.getArtikel(page, limit);
      final totalData = jsonDecode(getArtikel.body)["totalData"];

      final data = await ArtikelController.getArtikel(page, limit);

      setState(() {
        artikelAll.addAll(data);
        filteredArtikel = artikelAll;

        if (artikelAll.length >= totalData) {
          hasMore = false;
        } else {
          page++;
        }
      });
    } catch (e) {
      debugPrint("Gagal memuat artikel: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  void filterArtikel(String query) {
    setState(() {
      filteredArtikel = artikelAll.where((artikel) {
        final title = artikel.title.toLowerCase();
        final search = query.toLowerCase();
        return title.contains(search);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    loadingProfile
                        ? CircleAvatar(
                            backgroundImage: const AssetImage(
                              'assets/images/alwanrafa.jpg',
                            ),
                            radius: 25,
                          )
                        : CircleAvatar(
                            radius: 25,
                            backgroundImage: profileImage != null
                                ? FileImage(profileImage!)
                                : const AssetImage('assets/images/alwanrafa.jpg')
                                      as ImageProvider,
                          ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'HAIII',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(username, style: const TextStyle(fontSize: 15)),
                      ],
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.notifications,
                      color: Color(0xFFD1A824),
                      size: 30,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: searchController,
                  onChanged: filterArtikel,
                  decoration: InputDecoration(
                    hintText: "Cari Tempat Wisata",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: const Color(0xFFD1A824).withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Populer",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                FutureBuilder(
                  future: ArtikelController.getArtikel(1, 4),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      final artikelList = snapshot.data ?? [];
                      return Column(
                        children: [
                          GridArtikelPopuler(artikelList: artikelList),
                          const SizedBox(height: 20),
                          Container(
                            width: double.infinity,
                            height: 90,
                            decoration: BoxDecoration(
                              color: const Color(0xFFD1A824),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Row(
                                children: [
                                  Image.asset(
                                    'assets/icons/news-paper.png',
                                    width: 40,
                                    height: 40,
                                  ),
                                  const SizedBox(width: 15),
                                  const Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Lihat Artikel Kamu",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "Yuk, Mulai Buat Artikel Kamu Sendiri",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  CircleAvatar(
                                    backgroundColor: Colors.white,
                                    child: IconButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const ArticleFromScreen(
                                                  isEdit: false,
                                                ),
                                          ),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.arrow_forward,
                                        color: Color(0xFFD1A824),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Artikel Lainnya",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 12,
                        color: const Color(0xFFD1A824),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                GridArtikelAll(artikelList: filteredArtikel),
                const SizedBox(height: 10),
                if (hasMore)
                  Center(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : loadArtikel,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD1A824),
                      ),
                      child: isLoading
                          ? const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              "Load More",
                              style: TextStyle(color: Colors.white),
                            ),
                    ),
                  )
                else
                  const Center(child: Text("Semua artikel sudah dimuat")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
