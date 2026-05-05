import 'package:flutter/material.dart';

void main() {
  runApp(const SilphCoApp());
}

class Pokemon {
  final String name;
  final String type;
  final String desc;
  final Map<String, String> stats;
  final String ability;
  final String weakness;
  final String evolution;
  final String role;
  final List<String> partners;
  final String imagePath;

  Pokemon({
    required this.name,
    required this.type,
    required this.desc,
    required this.stats,
    this.ability = "-",
    this.weakness = "-",
    this.evolution = "-",
    required this.role,
    required this.partners,
    required this.imagePath,
  });
}

// DATABASE POKEMON
final List<Pokemon> pokedexData = [
  Pokemon(
    name: "Bulbasaur 🌱",
    type: "Grass / Poison",
    imagePath: "assets/images/bulbasaur.png",
    stats: {"HP": "45", "Atk": "49", "Def": "49", "Sp.Atk": "65", "Sp.Def": "65", "Speed": "45"},
    ability: "Overgrow", weakness: "Fire, Ice, Flying, Psychic",
    evolution: "Ivysaur (Lv.16)", desc: "Bulbasaur mengandalkan keseimbangan antara offense dan defense.",
    role: "Support / Tank awal game.", partners: ["Pikachu", "Growlithe"],
  ),
  Pokemon(
    name: "Charizard 🔥🐉",
    type: "Fire / Flying",
    imagePath: "assets/images/charizard.png",
    stats: {"HP": "78", "Atk": "84", "Def": "78", "Sp.Atk": "109", "Sp.Def": "85", "Speed": "100"},
    ability: "Blaze", weakness: "Rock (x4), Water, Electric",
    evolution: "Final", desc: "Attacker cepat dengan damage tinggi.",
    role: "Special Attacker / Sweeper.", partners: ["Blastoise", "Jolteon"],
  ),
  Pokemon(
    name: "Blastoise 💧",
    type: "Water",
    imagePath: "assets/images/blastoise.png",
    stats: {"HP": "79", "Atk": "83", "Def": "100", "Sp.Atk": "85", "Sp.Def": "105", "Speed": "78"},
    ability: "Torrent", weakness: "Electric, Grass",
    desc: "Tank kuat dengan defense tinggi.",
    role: "Tank / Defensive Support.", partners: ["Venusaur", "Dragonite"],
  ),
  Pokemon(
    name: "Pikachu ⚡",
    type: "Electric",
    imagePath: "assets/images/pikachu.png",
    stats: {"HP": "35", "Atk": "55", "Def": "40", "Sp.Atk": "50", "Sp.Def": "50", "Speed": "90"},
    ability: "Static", weakness: "Ground",
    desc: "Pokémon cepat dengan serangan listrik.",
    role: "Fast Attacker / Utility.", partners: ["Charizard", "Bulbasaur"],
  ),
  Pokemon(
    name: "Gengar 👻",
    type: "Ghost / Poison",
    imagePath: "assets/images/gengar.png",
    stats: {"HP": "60", "Atk": "65", "Def": "60", "Sp.Atk": "130", "Sp.Def": "75", "Speed": "110"},
    ability: "Cursed Body", weakness: "Ghost, Dark, Psychic",
    desc: "Glass cannon dengan Special Attack tinggi.",
    role: "Special Sweeper.", partners: ["Snorlax", "Alakazam"],
  ),
  Pokemon(
    name: "Dragonite 🐉",
    type: "Dragon / Flying",
    imagePath: "assets/images/dragonite.png",
    stats: {"HP": "91", "Atk": "134", "Def": "95", "Sp.Atk": "100", "Sp.Def": "100", "Speed": "80"},
    ability: "Inner Focus", weakness: "Ice (x4), Rock, Dragon",
    desc: "Pseudo-legendary dengan stat tinggi.",
    role: "Physical Sweeper / All-rounder", partners: ["Heatran", "Blastoise"],
  ),
  Pokemon(
    name: "Snorlax 😴",
    type: "Normal",
    imagePath: "assets/images/snorlax.png",
    stats: {"HP": "160", "Atk": "110", "Def": "65", "Sp.Def": "110", "Speed": "30"},
    ability: "Thick Fat", weakness: "Fighting",
    desc: "Tank dengan HP besar.",
    role: "Tank / Wall", partners: ["Gengar", "Excadrill"],
  ),
  Pokemon(
    name: "Eevee 🧬",
    type: "Normal",
    imagePath: "assets/images/eevee.png",
    stats: {"HP": "55", "Atk": "55", "Def": "50", "Sp.Atk": "45", "Sp.Def": "65", "Speed": "55"},
    ability: "Adaptability", weakness: "Fighting",
    desc: "Unik karena punya banyak evolusi.",
    role: "Flexible / Support", partners: ["Jolteon", "Vaporeon"],
  ),
  Pokemon(
    name: "Vaporeon 💧",
    type: "Water",
    imagePath: "assets/images/vaporeon.png",
    stats: {"HP": "130", "Atk": "65", "Def": "60", "Sp.Atk": "110", "Sp.Def": "95", "Speed": "65"},
    ability: "Water Absorb", desc: "Tank spesial dengan HP besar.",
    role: "Special Tank / Support", partners: ["Jolteon", "Flareon"],
  ),
  Pokemon(
    name: "Jolteon ⚡",
    type: "Electric",
    imagePath: "assets/images/jolteon.png",
    stats: {"HP": "65", "Atk": "65", "Def": "60", "Sp.Atk": "110", "Sp.Def": "95", "Speed": "130"},
    ability: "Volt Absorb", desc: "Salah satu Pokémon tercepat.",
    role: "Fast Special Sweeper", partners: ["Vaporeon", "Charizard"],
  ),
  Pokemon(
    name: "Flareon 🔥",
    type: "Fire",
    imagePath: "assets/images/flareon.png",
    stats: {"HP": "65", "Atk": "130", "Def": "60", "Sp.Def": "110", "Speed": "65"},
    desc: "Damage fisik tinggi tapi agak lambat.",
    role: "Physical Attacker", partners: ["Jolteon", "Tyranitar"],
  ),
  Pokemon(
    name: "Lucario 🐺",
    type: "Fighting / Steel",
    imagePath: "assets/images/lucario.png",
    stats: {"HP": "70", "Atk": "110", "Def": "70", "Sp.Atk": "115", "Speed": "90"},
    desc: "Fighter dengan aura power.",
    role: "Mixed Sweeper", partners: ["Gengar", "Garchomp"],
  ),
  Pokemon(
    name: "Greninja 🥷",
    type: "Water / Dark",
    imagePath: "assets/images/greninja.png",
    stats: {"HP": "72", "Atk": "95", "Sp.Atk": "103", "Speed": "122"},
    desc: "Ninja Pokémon super cepat.",
    role: "Speed Sweeper", partners: ["Aegislash", "Garchomp"],
  ),
  Pokemon(
    name: "Machamp 💪",
    type: "Fighting",
    imagePath: "assets/images/machamp.png",
    stats: {"HP": "90", "Atk": "130", "Def": "80", "Speed": "55"},
    desc: "Petarung kuat dengan 4 tangan.",
    role: "Physical Attacker", partners: ["Alakazam", "Gengar"],
  ),
  Pokemon(
    name: "Alakazam 🧠",
    type: "Psychic",
    imagePath: "assets/images/alakazam.png",
    stats: {"HP": "55", "Sp.Atk": "135", "Speed": "120"},
    desc: "Glass cannon dengan kecerdasan tinggi.",
    role: "Special Sweeper", partners: ["Machamp", "Gengar"],
  ),
  Pokemon(
    name: "Gyarados 🐉",
    type: "Water / Flying",
    imagePath: "assets/images/gyarados.png",
    stats: {"Atk": "125", "HP": "95", "Def": "79"},
    desc: "Agresif dan kuat secara fisik.",
    role: "Physical Sweeper", partners: ["Jolteon", "Garchomp"],
  ),
  Pokemon(
    name: "Tyranitar 🪨",
    type: "Rock / Dark",
    imagePath: "assets/images/tyranitar.png",
    stats: {"Atk": "134", "HP": "100", "Def": "110"},
    desc: "Tank + attacker kuat.",
    role: "Tank / Sweeper", partners: ["Garchomp", "Rotom-Wash"],
  ),
];

class SilphCoApp extends StatelessWidget {
  const SilphCoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.red, useMaterial3: true),
      home: const PokedexHome(),
    );
  }
}

class PokedexHome extends StatelessWidget {
  const PokedexHome({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Raisya 9B ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.75,
        ),
        itemCount: pokedexData.length,
        itemBuilder: (context, index) {
          final p = pokedexData[index];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(pokemon: p))),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Hero(
                        tag: p.name,
                        // --- BACKGROUND IMAGE DENGAN RADIUS ---
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100, // Warna background kotak
                            borderRadius: BorderRadius.circular(20), // RADIUS di sini
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              p.imagePath,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(p.type, style: const TextStyle(fontSize: 12, color: Colors.grey)),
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

class DetailPage extends StatelessWidget {
  final Pokemon pokemon;
  const DetailPage({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pokemon.name), backgroundColor: Colors.red, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: pokemon.name,
                // --- BACKGROUND IMAGE DI DETAIL DENGAN RADIUS ---
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(30), // RADIUS di halaman detail
                    border: Border.all(color: Colors.red.shade100, width: 2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Image.asset(
                      pokemon.imagePath, 
                      fit: BoxFit.contain,
                      errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 150),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(pokemon.name, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text(pokemon.type, style: const TextStyle(fontSize: 18, color: Colors.redAccent)),
            const Divider(height: 30),
            const Text("📊 BASE STATS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10, 
              runSpacing: 10, 
              children: pokemon.stats.entries.map((e) => Chip(
                backgroundColor: Colors.grey.shade50,
                label: Text("${e.key}: ${e.value}"),
              )).toList(),
            ),
            const SizedBox(height: 20),
            Text("Ability: ${pokemon.ability}", style: const TextStyle(fontSize: 16)),
            Text("Weakness: ${pokemon.weakness}", style: const TextStyle(fontSize: 16)),
            const Divider(height: 30),
            const Text("🧠 DESCRIPTION", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text(pokemon.desc, style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 20),
            const Text("🤝 BEST PARTNERS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Wrap(
              spacing: 8, 
              children: pokemon.partners.map((p) => Chip(
                backgroundColor: Colors.red.shade50, 
                label: Text(p),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }
}