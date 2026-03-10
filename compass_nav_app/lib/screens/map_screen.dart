import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  Marker? _destinationMarker;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(35.6812, 139.7671), // Default to Tokyo Station
    zoom: 14.0,
  );

  void _onMapTapped(LatLng position) {
    setState(() {
      _destinationMarker = Marker(
        markerId: const MarkerId('destination'),
        position: position,
      );
    });
    Provider.of<NavigationState>(context, listen: false).setDestination(position);
  }

  @override
  Widget build(BuildContext context) {
    final navState = Provider.of<NavigationState>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Destination'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: _initialPosition,
            onMapCreated: (controller) => _mapController = controller,
            onTap: _onMapTapped,
            markers: _destinationMarker != null ? {_destinationMarker!} : {},
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          if (navState.destination != null)
            Positioned(
              bottom: 40,
              left: 20,
              right: 20,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/compass');
                },
                child: const Text(
                  'Go Here',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
