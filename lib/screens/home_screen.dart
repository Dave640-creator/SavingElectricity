import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:animate_do/animate_do.dart';
import '../core/app_colors.dart';
import '../providers/energy_provider.dart';
import '../widgets/usage_ring.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Accessing our "brain" (state)
    // MULA SA: final savedKwh = ref.watch(energySavedProvider);
    // GAWING:
    final stats = ref.watch(userStatsProvider); // Kinukuha ang buong UserStats
    final savedKwh = stats.savedKwh; // Eto na yung dating savedKwh
    final goalPercent = ref.watch(
      goalPercentageProvider,
    ); // Automatic calculation

    Text("Saved: ${stats.savedKwh} kWh");
    Text("Points: ${stats.ecoPoints}");

    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Glow (Visual Depth)
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentGreen.withOpacity(0.05),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Header
                  FadeInDown(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Current Status",
                              style: TextStyle(color: AppColors.textFaded),
                            ),
                            Text(
                              "Eco-Warrior Mode",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textMain,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.bolt,
                            color: AppColors.accentGreen,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 50),

                  // 2. The Interactive Energy Ring
                  Center(
                    child: FadeIn(
                      delay: const Duration(milliseconds: 400),
                      child: UsageRing(percent: goalPercent),
                    ),
                  ),

                  const SizedBox(height: 60),

                  // 3. Glassmorphic Stats Card
                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: GlassmorphicContainer(
                      width: double.infinity,
                      height: 140,
                      borderRadius: 24,
                      blur: 15,
                      alignment: Alignment.center,
                      border: 1.5,
                      linearGradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.1),
                          Colors.white.withOpacity(0.05),
                        ],
                      ),
                      borderGradient: LinearGradient(
                        colors: [
                          AppColors.accentGreen.withOpacity(0.5),
                          Colors.transparent,
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Palitan ang Icons.leaf_round ng Icons.eco o Icons.energy_savings_leaf
                          _QuickStat(
                            label: "Saved Today",
                            value: "$savedKwh kWh",
                            icon: Icons.eco, // <--- ITO ANG IPALIT MO
                          ),
                          Container(
                            width: 1,
                            height: 50,
                            color: Colors.white10,
                          ),
                          const _QuickStat(
                            label: "Avg. Daily",
                            value: "5.2 kWh",
                            icon: Icons.speed,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 4. Action Section
                  const Text(
                    "Today's Challenge",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 15),
                  _ChallengeTile(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const _QuickStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: AppColors.accentGreen, size: 20),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: AppColors.textFaded, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textMain,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _ChallengeTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.eco_outlined, color: AppColors.energyOrange),
          const SizedBox(width: 15),
          const Expanded(
            child: Text(
              "Unplug chargers when not in use",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          TextButton(onPressed: () {}, child: const Text("Join")),
        ],
      ),
    );
  }
}
