import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/region.dart';
import '../services/region_service.dart';
import '../widgets/polygon_renderer.dart';

// Events
abstract class MapEvent extends Equatable {
  const MapEvent();

  @override
  List<Object?> get props => [];
}

class SearchRegionRequested extends MapEvent {
  final String query;

  const SearchRegionRequested({required this.query});

  @override
  List<Object?> get props => [query];
}

class MapTypeChanged extends MapEvent {
  final MapType mapType;

  const MapTypeChanged({required this.mapType});

  @override
  List<Object?> get props => [mapType];
}

class ClearRegion extends MapEvent {}

// States
abstract class MapState extends Equatable {
  const MapState();

  @override
  List<Object?> get props => [];
}

class MapInitial extends MapState {}

class MapLoading extends MapState {}

class MapLoaded extends MapState {
  final Region region;
  final Set<Polygon> polygons;
  final MapType mapType;
  final List<String> recentSearches;

  const MapLoaded({
    required this.region,
    required this.polygons,
    required this.mapType,
    required this.recentSearches,
  });

  @override
  List<Object?> get props => [region, polygons, mapType, recentSearches];

  MapLoaded copyWith({
    Region? region,
    Set<Polygon>? polygons,
    MapType? mapType,
    List<String>? recentSearches,
  }) {
    return MapLoaded(
      region: region ?? this.region,
      polygons: polygons ?? this.polygons,
      mapType: mapType ?? this.mapType,
      recentSearches: recentSearches ?? this.recentSearches,
    );
  }
}

class MapError extends MapState {
  final String message;

  const MapError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class MapBloc extends Bloc<MapEvent, MapState> {
  final RegionService _regionService;

  MapBloc({required RegionService regionService})
    : _regionService = regionService,
      super(MapInitial()) {
    on<SearchRegionRequested>(_onSearchRegionRequested);
    on<MapTypeChanged>(_onMapTypeChanged);
    on<ClearRegion>(_onClearRegion);
  }

  Future<void> _onSearchRegionRequested(
    SearchRegionRequested event,
    Emitter<MapState> emit,
  ) async {
    emit(MapLoading());

    final response = await _regionService.searchRegion(event.query);

    response.when(
      success: (region) {
        final polygons = _createPolygonsFromRegion(region);
        final recentSearches = _updateRecentSearches(event.query);

        emit(
          MapLoaded(
            region: region,
            polygons: polygons,
            mapType: MapType.normal,
            recentSearches: recentSearches,
          ),
        );
      },
      failure: (message) {
        emit(MapError(message: message));
      },
    );
  }

  void _onMapTypeChanged(MapTypeChanged event, Emitter<MapState> emit) {
    if (state is MapLoaded) {
      final currentState = state as MapLoaded;
      emit(currentState.copyWith(mapType: event.mapType));
    }
  }

  void _onClearRegion(ClearRegion event, Emitter<MapState> emit) {
    emit(MapInitial());
  }

  Set<Polygon> _createPolygonsFromRegion(Region region) {
    return PolygonRenderer.createPolygonsFromRegion(region);
  }

  List<String> _updateRecentSearches(String query) {
    // This would typically use SharedPreferences to persist recent searches
    // For now, return a simple list
    return [query];
  }
}
