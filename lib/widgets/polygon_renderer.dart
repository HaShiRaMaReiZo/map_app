import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/region.dart';

class PolygonRenderer {
  static Set<Polygon> createPolygonsFromRegion(Region region) {
    try {
      // Parse the geom JSON string
      final geomData = jsonDecode(region.geom);
      final polygons = <Polygon>{};

      if (geomData['type'] == 'MultiPolygon') {
        final coordinates = geomData['coordinates'] as List;

        for (int i = 0; i < coordinates.length; i++) {
          final polygonCoords = coordinates[i] as List;

          for (int j = 0; j < polygonCoords.length; j++) {
            final ring = polygonCoords[j] as List;
            final points = <LatLng>[];

            for (int k = 0; k < ring.length; k++) {
              final coord = ring[k] as List;
              if (coord.length >= 2) {
                final lng = coord[0] as double;
                final lat = coord[1] as double;
                points.add(LatLng(lat, lng));
              }
            }

            if (points.length >= 3) {
              polygons.add(
                Polygon(
                  polygonId: PolygonId('${region.objectid1}_${i}_$j'),
                  points: points,
                  fillColor: Colors.blue.withOpacity(0.3),
                  strokeColor: Colors.blue,
                  strokeWidth: 2,
                ),
              );
            }
          }
        }
      } else if (geomData['type'] == 'Polygon') {
        final coordinates = geomData['coordinates'] as List;

        for (int i = 0; i < coordinates.length; i++) {
          final ring = coordinates[i] as List;
          final points = <LatLng>[];

          for (int j = 0; j < ring.length; j++) {
            final coord = ring[j] as List;
            if (coord.length >= 2) {
              final lng = coord[0] as double;
              final lat = coord[1] as double;
              points.add(LatLng(lat, lng));
            }
          }

          if (points.length >= 3) {
            polygons.add(
              Polygon(
                polygonId: PolygonId('${region.objectid1}_$i'),
                points: points,
                fillColor: Colors.blue.withOpacity(0.3),
                strokeColor: Colors.blue,
                strokeWidth: 2,
              ),
            );
          }
        }
      }

      return polygons;
    } catch (e) {
      print('Error parsing polygon data: $e');
      return <Polygon>{};
    }
  }

  static LatLngBounds calculateBounds(Set<Polygon> polygons) {
    if (polygons.isEmpty) {
      return LatLngBounds(
        southwest: LatLng(16.0, 96.0),
        northeast: LatLng(17.0, 97.0),
      );
    }

    double minLat = double.infinity;
    double maxLat = -double.infinity;
    double minLng = double.infinity;
    double maxLng = -double.infinity;

    for (final polygon in polygons) {
      for (final point in polygon.points) {
        minLat = minLat < point.latitude ? minLat : point.latitude;
        maxLat = maxLat > point.latitude ? maxLat : point.latitude;
        minLng = minLng < point.longitude ? minLng : point.longitude;
        maxLng = maxLng > point.longitude ? maxLng : point.longitude;
      }
    }

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }
}
