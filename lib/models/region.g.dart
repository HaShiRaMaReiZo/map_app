// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'region.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegionImpl _$$RegionImplFromJson(Map<String, dynamic> json) => _$RegionImpl(
  objectid1: (json['objectid1'] as num).toInt(),
  st: json['st'] as String,
  geom: json['geom'] as String,
);

Map<String, dynamic> _$$RegionImplToJson(_$RegionImpl instance) =>
    <String, dynamic>{
      'objectid1': instance.objectid1,
      'st': instance.st,
      'geom': instance.geom,
    };

_$PolygonDataImpl _$$PolygonDataImplFromJson(Map<String, dynamic> json) =>
    _$PolygonDataImpl(
      type: json['type'] as String,
      coordinates: (json['coordinates'] as List<dynamic>)
          .map(
            (e) => (e as List<dynamic>)
                .map(
                  (e) => (e as List<dynamic>)
                      .map(
                        (e) => (e as List<dynamic>)
                            .map((e) => (e as num).toDouble())
                            .toList(),
                      )
                      .toList(),
                )
                .toList(),
          )
          .toList(),
    );

Map<String, dynamic> _$$PolygonDataImplToJson(_$PolygonDataImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
    };
