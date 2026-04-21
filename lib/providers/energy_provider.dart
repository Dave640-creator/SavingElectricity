import 'package:flutter/material.dart'; // Kailangan para sa IconData
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- 1. APPLIANCE MODEL ---
class Appliance {
  final String name;
  final IconData icon;
  final double consumption; // kWh per hour
  bool isOn;

  Appliance({
    required this.name,
    required this.icon,
    required this.consumption,
    this.isOn = false,
  });
}

// --- 2. USER STATS MODEL ---
class UserStats {
  final double savedKwh;
  final double monthlyUsage;
  final int ecoPoints;
  final int gardenLevel;
  final int streak;
  final double moneySaved;

  UserStats({
    required this.savedKwh,
    required this.monthlyUsage,
    required this.ecoPoints,
    required this.gardenLevel,
    required this.streak,
    required this.moneySaved,
  });

  UserStats copyWith({
    double? savedKwh,
    double? monthlyUsage,
    int? ecoPoints,
    int? gardenLevel,
    int? streak,
    double? moneySaved,
  }) {
    return UserStats(
      savedKwh: savedKwh ?? this.savedKwh,
      monthlyUsage: monthlyUsage ?? this.monthlyUsage,
      ecoPoints: ecoPoints ?? this.ecoPoints,
      gardenLevel: gardenLevel ?? this.gardenLevel,
      streak: streak ?? this.streak,
      moneySaved: moneySaved ?? this.moneySaved,
    );
  }
}

// --- 3. NOTIFIER (Ang Logic) ---
class UserStatsNotifier extends Notifier<UserStats> {
  // Dito natin ilalagay ang listahan ng devices para makita ng Screen
  final List<Appliance> devices = [
    Appliance(name: "Aircon", icon: Icons.ac_unit, consumption: 1.5),
    Appliance(name: "Smart TV", icon: Icons.tv, consumption: 0.2),
    Appliance(name: "Lights", icon: Icons.lightbulb_outline, consumption: 0.05),
    Appliance(
      name: "Fridge",
      icon: Icons.kitchen,
      consumption: 0.8,
      isOn: true,
    ),
  ];

  @override
  UserStats build() {
    return UserStats(
      savedKwh: 4.5,
      monthlyUsage: 124.5,
      ecoPoints: 1250,
      gardenLevel: 3,
      streak: 5,
      moneySaved: 54.0,
    );
  }

  // Eto yung function na hinahanap ng DevicesScreen
  void toggleDevice(int index) {
    devices[index].isOn = !devices[index].isOn;

    // Kung pinatay ang device, dagdag sa savings!
    if (!devices[index].isOn) {
      addSavings(devices[index].consumption);
    }

    // Refresh ang state para mag-update ang UI
    state = state.copyWith();
  }

  void addSavings(double amount) {
    double newSaved = state.savedKwh + amount;
    state = state.copyWith(
      savedKwh: newSaved,
      moneySaved: newSaved * 12.0, // ₱12 per kWh
      ecoPoints: state.ecoPoints + (amount * 10).toInt(),
    );
  }
}

// --- 4. THE PROVIDERS ---
final userStatsProvider = NotifierProvider<UserStatsNotifier, UserStats>(() {
  return UserStatsNotifier();
});

final goalPercentageProvider = Provider<double>((ref) {
  final stats = ref.watch(userStatsProvider);
  return (stats.savedKwh / 10.0).clamp(0.0, 1.0);
});
