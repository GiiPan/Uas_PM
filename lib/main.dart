import 'package:flutter/material.dart';

import 'Chat_Item.dart';
import 'login_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final List<Map<String, String>> chats = const [
    {
      "nama": "Lasia",
      "pesan": "okee,OTW",
      "bulan": "Januari",
    },
    {"nama": "Giaa", "pesan": "otw", "bulan": "Februari"},
    {"nama": "Tomi ", "pesan": " Ada keperluan ", "bulan": "Maret"},
    {"nama": "Dani", "pesan": " Kita mulai yokk", "bulan": "April"},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Chat Item")),
        body: ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            final chat = chats[index];

            return ChatItem(
              Nama: chat["nama"]!,
              Pesan: chat["pesan"]!,
              Bulan: chat["bulan"]!,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginPage(nama: chat["nama"]!),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}