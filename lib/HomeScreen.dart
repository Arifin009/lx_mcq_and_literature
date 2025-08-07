import 'package:flutter/material.dart';
import 'CardItem.dart';
import 'main_scaffold.dart';

class HomeScreen extends StatelessWidget {
  final List<CardItem> items = [
    CardItem(
      title: 'LXMCQ',
      description: 'চাকরির প্রস্তুতি, জব সলুশন ও লাইভ এক্সাম',
      url: 'https://lxmcq.com/',
      icon: Icons.school,
    ),
    CardItem(
      title: 'Literature Xpres',
      description: 'Get English Literature Hand Notes, Summary, Characters, Themes, Symbols and more.',
      url: 'https://literaturexpres.com/',
      icon: Icons.menu_book,
    ),
    CardItem(
      title: 'LXNOTES',
      description: 'ইংরেজি সাহিত্যের বাংলা সামারি, থিমস, কী ইনফো, ক্যারেক্টারস সবকিছু পাবেন এখানে।',
      url: 'https://lxnotes.com/',
      icon: Icons.note_alt,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'LX - MCQ & Literature',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        backgroundColor: Color(0xFF119B8C),  // You can change this to your preferred color
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            Text(
              'এক অ্যাপেই পাচ্ছেন চাকরির প্রস্তুতি, লাইভ এক্সাম, জব সলুশন, ইংরেজি সাহিত্যের হ্যান্ড নোট, বাংলা ইংরেজি সামারি সব কিছুই।',
              style: TextStyle(
                fontFamily: 'NotoSerifBengali',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                letterSpacing: 0.4,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.count(
                crossAxisCount: 1,
                childAspectRatio: 3,
                mainAxisSpacing: 12,
                children: items.map((item) {
                  return GestureDetector(
                    onTap: () {
                      MainScaffold.openWebView(item.title, item.url);
                    },
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Icon(item.icon, size: 48, color: Colors.indigo),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item.description,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
