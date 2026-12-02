import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD2A6), // Açık turuncu arkaplan
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7A00), // Turuncu AppBar
        title: const Text('Hakkında'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(height: 20),
              Text(
                "Sıcak Nokta",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                "Sıcak Nokta, İzmir’de yaşayan ihtiyaç sahiplerinin sıcak yemek,çorba ve yardım gibi desteklere kolayca ulaşabilmesi için geliştirilen bir mobil uygulamadır.\n",
                style: TextStyle(fontSize: 16),
              ),
              Text(
                "Uygulama; belediye destek noktaları, hayır kurumları ve gönüllü organizasyonlar tarafından sunulan gıda yardımlarını ve genel yardım nokalarını harita üzerinde konumlarıyla birlikte listeler. Böylece kullanıcılar kendilerine en yakın destek noktasını hızlıca bulabilir ve ihtiyaçlarını karşılayabilir.\n",
                style: TextStyle(fontSize: 16),
              ),
              Text(
                "Bu proje, Barış AVCI,Furkan DENİZ ve Hasan Ali ERDEM tarafından toplumsal dayanışmayı artırmak ve İzmir’deki yardım ağını daha etkili hale getirmek amacıyla geliştirilmiştir.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 30),
              Text(
                "Sıcak Nokta © 2025",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
