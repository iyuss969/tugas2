import 'package:flutter/material.dart';
import 'package:iyusssss_topup/models/game_model.dart';
import 'package:iyusssss_topup/pages/item_selection_page.dart';

class GameSelectionPage extends StatelessWidget {
  const GameSelectionPage({super.key});

  final List<Game> games = const [
    Game(
      name: "Mobile Legends", 
      imageUrl: "https://akmweb.youngjoygame.com/web/gms/image/427d938cf499c1ba32b0372e358d8c90.jpg",
      developer: "Moonton",
      label: "PROMO",
    ),
    Game(
      name: "Valorant", 
      imageUrl: "https://akmweb.youngjoygame.com/web/gms/image/427d938cf499c1ba32b0372e358d8c90.jpg",
      developer: "Riot Games",
      label: "NEW AGENT",
    ),
    Game(
      name: "Free Fire", 
      imageUrl: "https://akmweb.youngjoygame.com/web/gms/image/427d938cf499c1ba32b0372e358d8c90.jpg",
      developer: "Garena",
    ),
    // --- Tambahan 3 Game Baru ---
    Game(
      name: "Genshin Impact", 
      imageUrl: "https://akmweb.youngjoygame.com/web/gms/image/427d938cf499c1ba32b0372e358d8c90.jpg",
      developer: "HoYoverse",
      label: "TOP UP",
    ),
    Game(
      name: "Honor of Kings", 
      imageUrl: "https://akmweb.youngjoygame.com/web/gms/image/427d938cf499c1ba32b0372e358d8c90.jpg",
      developer: "Level Infinite",
      label: "HOT",
    ),
    Game(
      name: "PUBG Mobile", 
      imageUrl: "https://akmweb.youngjoygame.com/web/gms/image/427d938cf499c1ba32b0372e358d8c90.jpg",
      developer: "Tencent Games",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8941C),
      appBar: AppBar(
        title: const Text("IYUSS TOPUP", style: TextStyle(fontWeight: FontWeight.bold)), 
        centerTitle: true, 
        backgroundColor: Colors.transparent, 
        elevation: 0
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 12, 
          mainAxisSpacing: 12, 
          childAspectRatio: 0.8,
        ),
        itemCount: games.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => ItemSelectionPage(game: games[index]))
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Image.network(
                    games[index].imageUrl, 
                    fit: BoxFit.cover, 
                    width: double.infinity, 
                    height: double.infinity
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 55, 
                      width: double.infinity, 
                      color: Colors.black.withOpacity(0.8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            games[index].name, 
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            games[index].developer, 
                            style: const TextStyle(color: Colors.orange, fontSize: 11)
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (games[index].label != null)
                    Positioned(
                      top: 10, left: 0, right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            games[index].label!, 
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)
                          ),
                        ),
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