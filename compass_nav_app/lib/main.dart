import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'screens/map_screen.dart';
import 'screens/compass_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => NavigationState(),
      child: const CompassNavApp(),
    ),
  );
}

class NavigationState extends ChangeNotifier {
  LatLng? _destination;
  LatLng? get destination => _destination;

  void setDestination(LatLng location) {
    _destination = location;
    notifyListeners();
  }

  void clearDestination() {
    _destination = null;
    notifyListeners();
  }
}

class CompassNavApp extends StatelessWidget {
  const CompassNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Compass Nav',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MapScreen(),
      routes: {
        '/map': (context) => const MapScreen(),
        '/compass': (context) => const CompassScreen(),
      },
    );
  }
}
