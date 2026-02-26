import 'package:flutter/material.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = [
      {
        "title": "🎮 Torneo Gamer",
        "desc":
            "Competencia de Valorant y FIFA en el Centro Comercial Único."
      },
      {
        "title": "🎬 Cine al Aire Libre",
        "desc":
            "Película romántica en la Plaza del Carnaval."
      },
      {
        "title": "☕ Noche de Café",
        "desc":
            "Café interactivo con juegos de mesa."
      },
      {
        "title": "🎤 Concierto Indie",
        "desc":
            "Banda local en la Casa Cultural."
      },
    ];

    return Scaffold(
      appBar:
          AppBar(title: const Text("Eventos en Pasto 💙")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: events.length,
        itemBuilder: (_, index) {
          final event = events[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 6,
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    event["title"]!,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(event["desc"]!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFF4FC3F7),
                    ),
                    onPressed: () {},
                    child: const Text(
                        "Invitar a tu match 💕"),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}