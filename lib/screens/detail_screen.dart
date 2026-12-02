import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailScreen extends StatelessWidget {
  final String name;
  final String type;
  final String description;
  final String? serviceHours;
  final String? serviceDays;

  const DetailScreen({
    super.key,
    required this.name,
    required this.type,
    required this.description,
    this.serviceHours,
    this.serviceDays,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD2A6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7A00),
        title: Text(name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 3),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type,
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Açıklama:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(description),
              const SizedBox(height: 12),
              if (serviceHours != null) ...[
                const Text(
                  "🕒 Hizmet Saatleri:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(serviceHours!),
                const SizedBox(height: 8),
              ],
              if (serviceDays != null) ...[
                const Text(
                  "📅 Hizmet Günleri:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(serviceDays!),
                const SizedBox(height: 8),
              ],
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final Uri url = Uri.parse(
                        'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(name)}');
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url);
                    }
                  },
                  icon: const Icon(Icons.directions),
                  label: const Text("Yol Tarifi Al"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7A00),
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
