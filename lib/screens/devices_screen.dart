import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/energy_provider.dart';

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsNotifier = ref.read(userStatsProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Devices"),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemCount: statsNotifier.devices.length,
          itemBuilder: (context, index) {
            final device = statsNotifier.devices[index];
            return GestureDetector(
              onTap: () => statsNotifier.toggleDevice(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: device.isOn
                      ? const Color(0xFF00E676).withValues(alpha: 0.2)
                      : const Color(0xFF1E292E),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: device.isOn
                        ? const Color(0xFF00E676)
                        : Colors.white10,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      device.icon,
                      size: 40,
                      color: device.isOn
                          ? const Color(0xFF00E676)
                          : Colors.white54,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      device.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "${device.consumption} kWh/h",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white30,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      device.isOn ? "RUNNING" : "OFF",
                      style: TextStyle(
                        color: device.isOn ? Colors.green : Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
