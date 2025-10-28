import 'package:freezed_annotation/freezed_annotation.dart';

part 'region.freezed.dart';
part 'region.g.dart';

@freezed
class Region with _$Region {
  const factory Region({
    required int objectid1,
    required String st,
    required String geom,
  }) = _Region;

  factory Region.fromJson(Map<String, dynamic> json) => _$RegionFromJson(json);
}

@freezed
class PolygonData with _$PolygonData {
  const factory PolygonData({
    required String type,
    required List<List<List<List<double>>>> coordinates,
  }) = _PolygonData;

  factory PolygonData.fromJson(Map<String, dynamic> json) =>
      _$PolygonDataFromJson(json);
}
