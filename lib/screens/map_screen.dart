import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../bloc/map_bloc.dart';
import '../widgets/search_bar_widget.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TextEditingController _searchController = TextEditingController();
  MapType _currentMapType = MapType.normal;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(16.8661, 96.1951), // Yangon coordinates
    zoom: 10,
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Map App'),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<MapType>(
            icon: const Icon(Icons.layers),
            onSelected: (MapType mapType) {
              setState(() {
                _currentMapType = mapType;
              });
              context.read<MapBloc>().add(MapTypeChanged(mapType: mapType));
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(value: MapType.normal, child: Text('Normal')),
              const PopupMenuItem(
                value: MapType.satellite,
                child: Text('Satellite'),
              ),
              const PopupMenuItem(
                value: MapType.terrain,
                child: Text('Terrain'),
              ),
              const PopupMenuItem(value: MapType.hybrid, child: Text('Hybrid')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: SearchBarWidget(
              controller: _searchController,
              onSearch: _handleSearch,
            ),
          ),
          // Map
          Expanded(
            child: BlocBuilder<MapBloc, MapState>(
              builder: (context, state) {
                return Stack(
                  children: [
                    GoogleMap(
                      initialCameraPosition: _initialPosition,
                      mapType: _currentMapType,
                      polygons: state is MapLoaded ? state.polygons : {},
                      zoomControlsEnabled: true,
                      myLocationButtonEnabled: true,
                      myLocationEnabled: true,
                    ),
                    // Loading indicator
                    if (state is MapLoading)
                      const Center(child: CircularProgressIndicator()),
                    // Error message
                    if (state is MapError)
                      Positioned(
                        top: 16,
                        left: 16,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red[100],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.error, color: Colors.red),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  state.message,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  context.read<MapBloc>().add(ClearRegion());
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    // Recent searches
                    if (state is MapLoaded && state.recentSearches.isNotEmpty)
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 1,
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Recent Searches',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                children: state.recentSearches
                                    .map(
                                      (search) => Chip(
                                        label: Text(search),
                                        onDeleted: () {
                                          // Handle delete recent search
                                        },
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _handleSearch(String query) {
    if (query.trim().isNotEmpty) {
      context.read<MapBloc>().add(SearchRegionRequested(query: query.trim()));
    }
  }
}
