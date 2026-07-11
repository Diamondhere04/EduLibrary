import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> newsList = const [
    {
      "title": "Teknologi AI Semakin Berkembang",
      "summary":
          "AI kini berkembang pesat dan digunakan di berbagai bidang kehidupan.",
      "detail":
          "Artificial Intelligence (AI) kini menjadi salah satu teknologi yang berkembang sangat pesat di dunia. Teknologi ini telah digunakan dalam berbagai bidang seperti kesehatan, pendidikan, dan industri untuk membantu meningkatkan efisiensi kerja.\n\nSelain itu, AI juga mampu memberikan solusi cerdas dalam pengambilan keputusan berbasis data. Dengan perkembangan ini, AI diharapkan mampu membawa perubahan besar dalam kehidupan manusia di masa depan.",
      "image": "assets/img/ai.jpeg"
    },
    {
      "title": "Flutter Semakin Populer",
      "summary":
          "Flutter menjadi pilihan utama dalam pengembangan aplikasi mobile modern.",
      "detail":
          "Flutter merupakan framework open-source dari Google yang digunakan untuk membangun aplikasi mobile dengan tampilan yang menarik. Dengan satu basis kode, developer dapat membuat aplikasi untuk Android dan iOS secara bersamaan.\n\nPopularitas Flutter terus meningkat karena kemudahan penggunaannya dan performanya yang tinggi. Banyak perusahaan mulai beralih menggunakan Flutter untuk mengembangkan aplikasi mereka secara efisien.",
      "image": "assets/img/flutter.jpeg"
    },
    {
      "title": "Startup Digital Meningkat",
      "summary":
          "Startup digital terus berkembang pesat seiring kemajuan teknologi.",
      "detail":
          "Pertumbuhan startup digital di Indonesia semakin meningkat dari tahun ke tahun. Banyak anak muda yang mulai membangun bisnis berbasis teknologi dengan ide-ide kreatif dan inovatif.\n\nHal ini didukung oleh perkembangan teknologi dan akses internet yang semakin luas. Startup digital diharapkan dapat memberikan kontribusi besar terhadap pertumbuhan ekonomi nasional.",
      "image": "assets/img/startup.jpeg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Berita Terkini"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];

          return InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    title: news["title"]!,
                    desc: news["detail"]!,
                    image: news["image"]!,
                  ),
                ),
              );
            },
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.only(bottom: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                    child: Hero(
                      tag: news["image"]!,
                      child: Image.asset(
                        news["image"]!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          news["title"]!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          news["summary"]!,
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Baca Selengkapnya",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 14,
                              color: Colors.blue,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
