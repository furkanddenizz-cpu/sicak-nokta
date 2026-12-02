import 'package:flutter/material.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD2A6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7A00),
        title: const Text('Nasıl Kullanılır?'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Sıcak Nokta uygulamasını kullanmak oldukça basittir:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              
              // 🔥 1. MADDE
              _buildSection(
                title: "1) Konum İzni Ver",
                description: "Uygulamanın sana en yakın destek noktalarını gösterebilmesi için konum izni vermen gerekiyor.",
              ),
              const SizedBox(height: 12),
              
              // 🔥 2. MADDE
              _buildSection(
                title: "2) Haritayı Keşfet",
                description: "Açılan harita üzerinde İzmir’deki sıcak yemek, çorba, ve genel yardım gibi destek noktalarını görebilirsin.",
              ),
              const SizedBox(height: 12),
              
              // 🔥 3. MADDE
              _buildSection(
                title: "3) Yakınındaki Noktaları Gör",
                description: "Bulunduğun konuma en yakın yardım noktaları işaretlenmiştir. Detaylı bilgi alabilirsin.",
              ),
              
              const SizedBox(height: 20),
              
              // 🔥 Marker İKONLARI
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildIconWithText('lib/assets/icons/soup.png', 'Çorba'),
                  _buildIconWithText('lib/assets/icons/help.png', 'Yardım'),
                  _buildIconWithText('lib/assets/icons/food.png', 'Yemek'),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // 🔥 4. MADDE
              _buildSection(
                title: "4) Yol Tarifi Al",
                description: "Detay ekranındaki 'Yol Tarifi Al' butonuna tıklayarak rota oluşturabilirsin.",
              ),
              
              const SizedBox(height: 30),
              const Text(
                "Sıcak Nokta © 2025",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String description}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold, // 🔥 Başlık kalın
          ),
        ),
        const SizedBox(height: 6),
        Text(
          description,
          style: const TextStyle(
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildIconWithText(String assetPath, String text) {
    return Column(
      children: [
        Image.asset(
          assetPath,
          width: 48,
          height: 48,
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
