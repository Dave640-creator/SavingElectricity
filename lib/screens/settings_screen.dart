import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../core/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Mock data para sa mga appliances
  final List<Map<String, dynamic>> _appliances = [
    {"name": "Air Conditioner", "icon": Icons.ac_unit, "isEnabled": true},
    {"name": "Refrigerator", "icon": Icons.kitchen, "isEnabled": true},
    {"name": "Water Heater", "icon": Icons.hot_tub, "isEnabled": false},
    {
      "name": "Washing Machine",
      "icon": Icons.local_laundry_service,
      "isEnabled": true,
    },
    {"name": "Desktop PC", "icon": Icons.computer, "isEnabled": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Appliance Setup",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInDown(
              child: const Text(
                "What's in your home?",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const Text(
              "Select active appliances for better accuracy.",
              style: TextStyle(color: AppColors.textFaded),
            ),

            const SizedBox(height: 30),

            // Appliance List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _appliances.length,
              itemBuilder: (context, index) {
                return FadeInRight(
                  delay: Duration(milliseconds: 100 * index),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SwitchListTile(
                      value: _appliances[index]['isEnabled'],
                      onChanged: (val) {
                        setState(() {
                          _appliances[index]['isEnabled'] = val;
                        });
                      },
                      secondary: Icon(
                        _appliances[index]['icon'],
                        color: _appliances[index]['isEnabled']
                            ? AppColors.accentGreen
                            : AppColors.textFaded,
                      ),
                      title: Text(
                        _appliances[index]['name'],
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      activeColor: AppColors.accentGreen,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            // AI Energy Saving Tip Card
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.accentGreen.withOpacity(0.2),
                      Colors.transparent,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.accentGreen.withOpacity(0.3),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.auto_awesome, color: AppColors.accentGreen),
                    SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "Tip: Based on your setup, upgrading to an Inverter AC can save you up to 30% monthly.",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
