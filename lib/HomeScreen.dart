import 'package:flutter/material.dart';
import 'CardItem.dart';
import 'main_scaffold.dart'; // ✅ Import MainScaffold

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
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.count(
        crossAxisCount: 1,
        childAspectRatio: 3,
        mainAxisSpacing: 12,
        children: items.map((item) {
          return GestureDetector(
            onTap: () {
              // ✅ This opens WebView in current tab layout
              MainScaffold.openWebView(item.title, item.url);
            },
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                            style: TextStyle(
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
    );
  }
}
