import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart'; // Import geocoding
import 'package:permission_handler/permission_handler.dart';
//import 'package:softvence/features/home_screen.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import 'package:adhan/adhan.dart'; // Import adhan for the Coordinates class

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  bool _isLoading = false;

  Future<void> _getCurrentLocationAndNavigate() async {
    setState(() {
      _isLoading = true;
    });

    var status = await Permission.location.request();

    if (status.isGranted) {
      
        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);

        // --- NEW: Convert coordinates to a readable address ---
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        String locationString = "Your Current Location";
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          // Creates a more readable string like "Dhaka, Bangladesh"
          locationString = "${place.locality}, ${place.country}";
        }
        
        // Create a Coordinates object to pass to the HomeScreen for calculations
        final userCoordinates = Coordinates(position.latitude, position.longitude);

        if (mounted) {
          
      }
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),
              const Text(
                AppStrings.locationTitle,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                AppStrings.locationSubtitle,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                ),
              ),
              const Spacer(flex: 1),
              Image.asset(
                'assets/images/location page.png',
                height: 200,
              ),
              const Spacer(flex: 2),
              ElevatedButton(
                onPressed: _isLoading ? null : _getCurrentLocationAndNavigate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5A5A5A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(AppStrings.useCurrentLocation),
                          const SizedBox(width: 8),
                          Image.asset(
                            'assets/images/location-05.png',
                            width: 24,
                            height: 24,
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  
                },
                style: ElevatedButton.styleFrom(
                   backgroundColor: const Color(0xFF3B3B3B),
                   foregroundColor: Colors.white,
                   padding: const EdgeInsets.symmetric(vertical: 16),
                   shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(AppStrings.home),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}
