import 'package:flutter/material.dart';
import 'screen_arguments.dart';
import 'tujuan.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy (bisa diganti API)
    String cover =
        "https://images.unsplash.com/photo-1503736334956-4c8f8e92946d";
    String title = "Forza Motorsport 6: Apex";
    String genre = "Racing";
    String platform = "Windows";
    String publisher = "Microsoft";
    String release = "2015-09-15";
    String description =
        "Forza Motorsport 6: Apex is a free-to-play multiplayer racing game "
        "that comes from makers of one of the most popular video game racing series ever. "
        "It marks the first entry for the series on PC, after a decade on consoles. "
        "Microsoft and Turn 10 Studios bring the gameplay of Forza Motorsport 6 to Windows 10 machines "
        "with many of the same features as its paid console counterpart.\n\n"
        "Forza Motorsport 6 offers over 450 cars and 26 tracks, offering one of the most realistic racing experiences "
        "you can get in a video game. Races can have up to 24 players, competing on tracks found throughout the world "
        "and hand-crafted with exacting detail. Cars in the game include some of the most popular sports cars in the world, "
        "including the Lamborghini Huracan and the Ferrari 458 Italia. Tracks include such famous locales as the Indianapolis "
        "Motor Speedway, Nurburgring, and Watkins Glen.";

    return Scaffold(
      backgroundColor: Colors.blue, // 🟦 background biru
      body: SafeArea(
        child: Center(
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                Tujuan.routeName,
                arguments: ScreenArguments(
                  cover,
                  title,
                  description,
                  "", // short description tidak dipakai
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      cover,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Genre: $genre"),
                          Text("Platform: $platform"),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Publisher: $publisher"),
                          Text("Release: $release"),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
