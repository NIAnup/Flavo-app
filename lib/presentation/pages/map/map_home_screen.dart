import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart' as flutter_map;
import 'package:geolocator/geolocator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/style/text_style.dart';
import '../../../core/utils/screen_size/device_wrapper.dart';
import '../../../presentation/controllers/map_controller.dart';
import '../../../presentation/components/auto_trans_text.dart';
import '../../../core/services/permission_service.dart';
import '../../../core/routes/route_names.dart';
import '../../../presentation/components/custom_bottom_navigation.dart';
import '../../../presentation/controllers/navigation_controller.dart';
import 'request_bottom_sheet.dart';

class MapHomeScreen extends StatefulWidget {
  const MapHomeScreen({super.key});

  @override
  State<MapHomeScreen> createState() => _MapHomeScreenState();
}

class _MapHomeScreenState extends State<MapHomeScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  final MapController _mapController = Get.put(MapController());
  final PermissionService _permissionService = Get.put(PermissionService());
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Dialog state management
  bool _isLocationDialogOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeAnimations();
    _setupMapController();
    _checkPermissions();
  }

  void _initializeAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    _pulseController.repeat(reverse: true);
  }

  void _setupMapController() {
    // Listen for incoming requests using a timer approach
    Timer.periodic(const Duration(milliseconds: 500), (timer) {
      print(
          'Checking for incoming request: ${_mapController.hasIncomingRequest}');
      print(
          'Checking for incoming request: ${_mapController.currentLocation?.latitude}');
      print(
          'Checking for incoming request: ${_mapController.currentLocation?.longitude}');
      if (_mapController.hasIncomingRequest) {
        print('Incoming request detected, showing bottom sheet');
        _showRequestBottomSheet();
        timer.cancel();
      }
    });

    // Listen for permission changes
    ever(_permissionService.locationPermissionGrantedRx, (bool granted) {
      _checkPermissionStatus();
    });
    ever(_permissionService.notificationPermissionGrantedRx, (bool granted) {
      _checkPermissionStatus();
    });
    ever(_permissionService.audioPermissionGrantedRx, (bool granted) {
      _checkPermissionStatus();
    });

    // Monitor location service status
    _startLocationMonitoring();
  }

  void _startLocationMonitoring() {
    // Check location status every 3 seconds
    Timer.periodic(const Duration(seconds: 3), (timer) {
      _checkLocationServiceStatus();
    });
  }

  Future<void> _checkLocationServiceStatus() async {
    try {
      // Check if location service is enabled
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      print('Location service enabled: $serviceEnabled');

      // Check if location permission is granted
      final permissionGranted = _permissionService.locationPermissionGranted;
      print('Location permission granted: $permissionGranted');

      if (!serviceEnabled || !permissionGranted) {
        // Only show dialog if not already open
        if (!_isLocationDialogOpen) {
          _showLocationRequiredDialog();
        }
      } else {
        // Location is working, close dialog if open
        if (_isLocationDialogOpen) {
          _closeLocationDialog();
        }
      }
    } catch (e) {
      print('Error checking location service: $e');
    }
  }

  void _showLocationRequiredDialog() {
    // Mark dialog as open
    _isLocationDialogOpen = true;

    // Check what exactly is missing
    final serviceEnabled = Geolocator.isLocationServiceEnabled();
    final permissionGranted = _permissionService.locationPermissionGranted;

    String title = 'Location Required';
    String content =
        'Please enable location services to use the map and provide driver services.';

    if (!permissionGranted && serviceEnabled == false) {
      title = 'Location Permission & Service Required';
      content =
          'Please grant location permission and enable location services to use the map.';
    } else if (!permissionGranted) {
      title = 'Location Permission Required';
      content =
          'Please grant location permission to use the map and provide driver services.';
    } else if (serviceEnabled == false) {
      title = 'Location Service Required';
      content =
          'Please enable location services in device settings to use the map.';
    }

    showDialog(
        context: Get.context!,
        builder: (context) => WillPopScope(
            onWillPop: () async => false,
            child: AlertDialog(
              title: AutoTransText(title),
              content: AutoTransText(content),
              actions: [
                TextButton(
                  onPressed: () {
                    _handleLocationIssue();
                  },
                  child: const AutoTransText('Fix Location'),
                ),
              ],
            )),
        barrierDismissible: false,
        useRootNavigator: false);
  }

  void _closeLocationDialog() {
    if (_isLocationDialogOpen) {
      _isLocationDialogOpen = false;
      Get.back();
    }
  }

  void _handleLocationIssue() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    final permissionGranted = _permissionService.locationPermissionGranted;

    if (!permissionGranted) {
      // Request location permission
      await _permissionService.requestLocationPermission();
    } else if (!serviceEnabled) {
      // Open location settings
      _openLocationSettings();
    }
  }

  void _openLocationSettings() {
    // Open device location settings
    Geolocator.openLocationSettings();
  }

  Widget _buildLocationStatusIndicator() {
    return Obx(() {
      final locationGranted = _permissionService.locationPermissionGranted;

      if (!locationGranted) {
        return Positioned(
          top: 20,
          left: 20,
          right: 20,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColor.orangeColor,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.location_off,
                  color: AppColor.whiteColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AutoTransText(
                    'Location permission required',
                    style: const TextStyle(
                      color: AppColor.whiteColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _showLocationRequiredDialog,
                  child: const Icon(
                    Icons.settings,
                    color: AppColor.whiteColor,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        );
      }

      return const SizedBox.shrink();
    });
  }

  void _checkPermissionStatus() {
    if (_permissionService.allCriticalPermissionsGranted) {
      print('All permissions granted, permission screen should hide');
      // The permission screen will automatically hide due to the build method check
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // Reset dialog state when app resumes
      _isLocationDialogOpen = false;
      // Check location status again
      _checkLocationServiceStatus();
    }
  }

  /// Check and request permissions
  Future<void> _checkPermissions() async {
    // Refresh permission status first
    await _permissionService.refreshPermissions();

    // Check if all critical permissions are granted
    if (!_permissionService.allCriticalPermissionsGranted) {
      print('Permissions not granted, showing permission screen');
      // Show permission request screen
      Get.toNamed(RouteNames.permissionRequest);
    } else {
      print('All permissions granted, continuing to map');
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pulseController.dispose();
    super.dispose();
  }

  void _showRequestBottomSheet() {
    print('_showRequestBottomSheet called');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false, // Prevent dismissing by tapping outside
      enableDrag: false, // Prevent dismissing by dragging down
      builder: (context) => const RequestBottomSheet(),
    );
    print('Modal bottom sheet shown');
  }

  /// Build permission status indicator
  Widget _buildPermissionStatusIndicator() {
    return Obx(() {
      final allGranted = _permissionService.allCriticalPermissionsGranted;
      return GestureDetector(
        onTap: () {
          if (!allGranted) {
            Get.toNamed(RouteNames.permissionRequest);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: allGranted
                ? AppColor.lightGreenConstant.withOpacity(0.1)
                : AppColor.orangeColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: allGranted
                  ? AppColor.lightGreenConstant
                  : AppColor.orangeColor,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                allGranted ? Icons.check_circle : Icons.warning,
                color: allGranted
                    ? AppColor.lightGreenConstant
                    : AppColor.orangeColor,
                size: 16,
              ),
              const SizedBox(width: 4),
              AutoTransText(
                allGranted ? 'Ready' : 'Permissions',
                style: TextStyle(
                  color: allGranted
                      ? AppColor.lightGreenConstant
                      : AppColor.orangeColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  /// Test function to manually trigger incoming request
  void _testIncomingRequest() {
    print('Manual test request triggered');
    final testRequest = {
      'id': 'manual-test-${DateTime.now().millisecondsSinceEpoch}',
      'userName': 'Test User',
      'userLocation': {
        'latitude': 28.6139,
        'longitude': 77.2090,
        'address': 'Test Location, India',
      },
      'bloodTestInfo': 'Manual Test Request',
      'price': '₹300',
      'status': 'pending',
      'createdAt': DateTime.now().millisecondsSinceEpoch,
    };
    print('Calling showIncomingRequest with: $testRequest');
    _mapController.showIncomingRequest(testRequest);
    print(
        'showIncomingRequest called, hasIncomingRequest: ${_mapController.hasIncomingRequest}');

    // Also directly show the bottom sheet for testing
    print('Directly showing bottom sheet for testing');
    _showRequestBottomSheet();
  }

  @override
  Widget build(BuildContext context) {
    // Set navigation controller to map home tab
    final NavigationController navController = Get.find<NavigationController>();
    navController.setCurrentIndex(0); // Map Home is index 0

    return DeviceWrapper(
      child: Scaffold(
        backgroundColor: AppColor.whiteColor,
        body: Stack(
          children: [
            // Map View
            _buildMapView(),

            // App Bar
            _buildAppBar(),

            // Status Bar
            _buildStatusBar(),

            // Map Controls
            _buildMapControls(),

            // Driver Status Card
            // _buildDriverStatusCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildMapView() {
    return Obx(() {
      if (!_mapController.isMapReady) {
        return Center(
          child: CircularProgressIndicator(
            color: AppColor.lightGreenConstant,
          ),
        );
      }

      return Stack(
        children: [
          flutter_map.FlutterMap(
            options: flutter_map.MapOptions(
              initialCenter: _mapController.currentLocation ??
                  const LatLng(28.6139, 77.2090),
              initialZoom: 15.0,
              minZoom: 10.0,
              maxZoom: 18.0,
              interactionOptions: const flutter_map.InteractionOptions(
                flags: flutter_map.InteractiveFlag.all,
              ),
            ),
            children: [
              // OpenStreetMap Tile Layer
              flutter_map.TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.bloodcollector.app',
                maxZoom: 18,
                subdomains: const ['a', 'b', 'c'],
              ),

              // Current Location Marker
              if (_mapController.currentLocation != null)
                flutter_map.MarkerLayer(
                  markers: [
                    flutter_map.Marker(
                      point: _mapController.currentLocation!,
                      width: 50,
                      height: 50,
                      child: AnimatedBuilder(
                        animation: _pulseAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _pulseAnimation.value,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColor.lightGreenConstant,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColor.blackColor,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColor.lightGreenConstant
                                        .withOpacity(0.3),
                                    blurRadius: 10,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.location_on,
                                color: AppColor.whiteColor,
                                size: 20,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // Location Status Indicator
          // _buildLocationStatusIndicator(),

          // // Bottom Navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: const CustomBottomNavigation(),
          ),
        ],
      );
    });
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 10,
          left: 16,
          right: 16,
          bottom: 10,
        ),
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Profile Picture
            GestureDetector(
              onTap: () {
                // Navigate to profile
                Get.snackbar(
                  'Profile',
                  'Profile feature coming soon',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.lightGreenConstant,
                  border: Border.all(
                    color: AppColor.whiteColor,
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.person,
                  color: AppColor.whiteColor,
                  size: 20,
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Permission Status Indicator
            _buildPermissionStatusIndicator(),

            const SizedBox(width: 16),

            // Online/Offline Switch
            Expanded(
              child: Obx(() => GestureDetector(
                    onTap: _mapController.toggleDriverStatus,
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: _mapController.isOnline
                            ? AppColor.lightGreenConstant
                            : AppColor.lightGry,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: AppColor.whiteColor,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.directions_car,
                            color: AppColor.whiteColor,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          AutoTransText(
                            _mapController.isOnline ? 'Online' : 'Offline',
                            style: AppTextStyle.pBold.copyWith(
                              color: AppColor.whiteColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
            ),

            const SizedBox(width: 16),

            // Search Icon
            GestureDetector(
              onTap: () {
                Get.snackbar(
                  'Search',
                  'Search feature coming soon',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.lightGreenConstant,
                ),
                child: const Icon(
                  Icons.search,
                  color: AppColor.whiteColor,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBar() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 70,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColor.lightGreenConstant,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.local_fire_department,
              color: AppColor.whiteColor,
              size: 16,
            ),
            const SizedBox(width: 8),
            AutoTransText(
              'Demand is very high',
              style: AppTextStyle.pRegular.copyWith(
                color: AppColor.whiteColor,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapControls() {
    return Positioned(
      bottom: 120,
      right: 16,
      child: Column(
        children: [
          // Center on current location
          FloatingActionButton(
            heroTag: "center_location",
            onPressed: _mapController.centerOnCurrentLocation,
            backgroundColor: AppColor.whiteColor,
            child: Icon(
              Icons.my_location,
              color: AppColor.lightGreenConstant,
            ),
          ),

          const SizedBox(height: 16),

          // Navigation toggle
          Obx(() => FloatingActionButton(
                heroTag: "navigation_toggle",
                onPressed: _mapController.toggleNavigation,
                backgroundColor: _mapController.isNavigating
                    ? AppColor.lightGreenConstant
                    : AppColor.whiteColor,
                child: Icon(
                  Icons.navigation,
                  color: _mapController.isNavigating
                      ? AppColor.whiteColor
                      : AppColor.lightGreenConstant,
                ),
              )),

          const SizedBox(height: 16),

          // Test Request Button (for testing only)
          FloatingActionButton(
            heroTag: "test_request",
            onPressed: _testIncomingRequest,
            backgroundColor: AppColor.orangeColor,
            child: const Icon(
              Icons.bug_report,
              color: AppColor.whiteColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDriverStatusCard() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Obx(() => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _mapController.isOnline
                            ? AppColor.lightGreenConstant
                            : AppColor.lightGry,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    AutoTransText(
                      _mapController.isOnline ? 'Online' : 'Offline',
                      style: AppTextStyle.pBold.copyWith(
                        fontSize: 16,
                        color: AppColor.blackTextColor,
                      ),
                    ),
                    const Spacer(),
                    AutoTransText(
                      'Today: ${_mapController.todayEarnings}',
                      style: AppTextStyle.pRegular.copyWith(
                        fontSize: 14,
                        color: AppColor.lightGry,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildStatItem(
                      'Completed',
                      '${_mapController.completedRequests}',
                      Icons.check_circle,
                    ),
                    const SizedBox(width: 24),
                    _buildStatItem(
                      'Pending',
                      '${_mapController.pendingRequests}',
                      Icons.pending,
                    ),
                    const SizedBox(width: 24),
                    _buildStatItem(
                      'Distance',
                      '${_mapController.getDistanceToSelected().toStringAsFixed(1)} km',
                      Icons.location_on,
                    ),
                  ],
                ),
              ],
            )),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColor.lightGreenConstant,
            size: 20,
          ),
          const SizedBox(height: 4),
          AutoTransText(
            value,
            style: AppTextStyle.pBold.copyWith(
              fontSize: 14,
              color: AppColor.blackTextColor,
            ),
          ),
          AutoTransText(
            label,
            style: AppTextStyle.pRegular.copyWith(
              fontSize: 12,
              color: AppColor.lightGry,
            ),
          ),
        ],
      ),
    );
  }
}
