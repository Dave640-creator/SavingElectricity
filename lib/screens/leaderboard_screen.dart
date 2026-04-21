import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../core/app_colors.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Eco-League",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Top 3 Podium (Visual Highlight)
          const SizedBox(height: 20),
          const _PodiumSection(),
          const SizedBox(height: 30),

          // Full Rankings List
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 20),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return FadeInUp(
                    delay: Duration(milliseconds: 100 * index),
                    child: _LeaderboardTile(rank: index + 4),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PodiumSection extends StatelessWidget {
  const _PodiumSection();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _PodiumUser(name: "Maria", rank: 2, height: 100, color: Colors.grey),
        _PodiumUser(
          name: "You",
          rank: 1,
          height: 140,
          color: AppColors.accentGreen,
        ),
        _PodiumUser(name: "Juan", rank: 3, height: 80, color: Colors.brown),
      ],
    );
  }
}

class _PodiumUser extends StatelessWidget {
  final String name;
  final int rank;
  final double height;
  final Color color;

  const _PodiumUser({
    required this.name,
    required this.rank,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: rank == 1 ? 35 : 25,
          backgroundColor: color.withOpacity(0.2),
          child: Icon(Icons.person, color: color),
        ),
        const SizedBox(height: 10),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Container(
          width: 60,
          height: height,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Center(
            child: Text(
              "#$rank",
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}

class _LeaderboardTile extends StatelessWidget {
  final int rank;
  const _LeaderboardTile({required this.rank});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Text(
        "$rank",
        style: const TextStyle(
          color: AppColors.textFaded,
          fontWeight: FontWeight.bold,
        ),
      ),
      title: const Text("EcoSaver_99"),
      subtitle: const Text("Garden Level 12"),
      trailing: const Text(
        "142 kWh Saved",
        style: TextStyle(
          color: AppColors.accentGreen,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
