import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  final List<String> categories = const [
    "الروايات",
    "التنمية البشرية",
    "القصص القصيرة",
    "كتب التاريخ",
    "كتب الأطفال",
    "كتب المدرسة",
    "السير الذاتية",
    "المقالات الأدبية",
    "كتب الفلسفة",
    "كتب الطب الحديث",
    "كتب العلوم",
    "كتب الفن",
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.pink.shade50,
        appBar: AppBar(
          backgroundColor: Colors.purple,
          title: const Text("تصنيفات الكتب"),
        ),
        body: ListView.builder(
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.purple.shade100,
              margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: const Icon(Icons.book, color: Colors.purple),
                title: Text(
                  categories[index],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
