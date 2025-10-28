// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'region.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Region _$RegionFromJson(Map<String, dynamic> json) {
  return _Region.fromJson(json);
}

/// @nodoc
mixin _$Region {
  int get objectid1 => throw _privateConstructorUsedError;
  String get st => throw _privateConstructorUsedError;
  String get geom => throw _privateConstructorUsedError;

  /// Serializes this Region to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Region
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RegionCopyWith<Region> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegionCopyWith<$Res> {
  factory $RegionCopyWith(Region value, $Res Function(Region) then) =
      _$RegionCopyWithImpl<$Res, Region>;
  @useResult
  $Res call({int objectid1, String st, String geom});
}

/// @nodoc
class _$RegionCopyWithImpl<$Res, $Val extends Region>
    implements $RegionCopyWith<$Res> {
  _$RegionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Region
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? objectid1 = null,
    Object? st = null,
    Object? geom = null,
  }) {
    return _then(
      _value.copyWith(
            objectid1: null == objectid1
                ? _value.objectid1
                : objectid1 // ignore: cast_nullable_to_non_nullable
                      as int,
            st: null == st
                ? _value.st
                : st // ignore: cast_nullable_to_non_nullable
                      as String,
            geom: null == geom
                ? _value.geom
                : geom // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RegionImplCopyWith<$Res> implements $RegionCopyWith<$Res> {
  factory _$$RegionImplCopyWith(
    _$RegionImpl value,
    $Res Function(_$RegionImpl) then,
  ) = __$$RegionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int objectid1, String st, String geom});
}

/// @nodoc
class __$$RegionImplCopyWithImpl<$Res>
    extends _$RegionCopyWithImpl<$Res, _$RegionImpl>
    implements _$$RegionImplCopyWith<$Res> {
  __$$RegionImplCopyWithImpl(
    _$RegionImpl _value,
    $Res Function(_$RegionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Region
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? objectid1 = null,
    Object? st = null,
    Object? geom = null,
  }) {
    return _then(
      _$RegionImpl(
        objectid1: null == objectid1
            ? _value.objectid1
            : objectid1 // ignore: cast_nullable_to_non_nullable
                  as int,
        st: null == st
            ? _value.st
            : st // ignore: cast_nullable_to_non_nullable
                  as String,
        geom: null == geom
            ? _value.geom
            : geom // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RegionImpl implements _Region {
  const _$RegionImpl({
    required this.objectid1,
    required this.st,
    required this.geom,
  });

  factory _$RegionImpl.fromJson(Map<String, dynamic> json) =>
      _$$RegionImplFromJson(json);

  @override
  final int objectid1;
  @override
  final String st;
  @override
  final String geom;

  @override
  String toString() {
    return 'Region(objectid1: $objectid1, st: $st, geom: $geom)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegionImpl &&
            (identical(other.objectid1, objectid1) ||
                other.objectid1 == objectid1) &&
            (identical(other.st, st) || other.st == st) &&
            (identical(other.geom, geom) || other.geom == geom));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, objectid1, st, geom);

  /// Create a copy of Region
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegionImplCopyWith<_$RegionImpl> get copyWith =>
      __$$RegionImplCopyWithImpl<_$RegionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RegionImplToJson(this);
  }
}

abstract class _Region implements Region {
  const factory _Region({
    required final int objectid1,
    required final String st,
    required final String geom,
  }) = _$RegionImpl;

  factory _Region.fromJson(Map<String, dynamic> json) = _$RegionImpl.fromJson;

  @override
  int get objectid1;
  @override
  String get st;
  @override
  String get geom;

  /// Create a copy of Region
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegionImplCopyWith<_$RegionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PolygonData _$PolygonDataFromJson(Map<String, dynamic> json) {
  return _PolygonData.fromJson(json);
}

/// @nodoc
mixin _$PolygonData {
  String get type => throw _privateConstructorUsedError;
  List<List<List<List<double>>>> get coordinates =>
      throw _privateConstructorUsedError;

  /// Serializes this PolygonData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PolygonData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PolygonDataCopyWith<PolygonData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PolygonDataCopyWith<$Res> {
  factory $PolygonDataCopyWith(
    PolygonData value,
    $Res Function(PolygonData) then,
  ) = _$PolygonDataCopyWithImpl<$Res, PolygonData>;
  @useResult
  $Res call({String type, List<List<List<List<double>>>> coordinates});
}

/// @nodoc
class _$PolygonDataCopyWithImpl<$Res, $Val extends PolygonData>
    implements $PolygonDataCopyWith<$Res> {
  _$PolygonDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PolygonData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? coordinates = null}) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            coordinates: null == coordinates
                ? _value.coordinates
                : coordinates // ignore: cast_nullable_to_non_nullable
                      as List<List<List<List<double>>>>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PolygonDataImplCopyWith<$Res>
    implements $PolygonDataCopyWith<$Res> {
  factory _$$PolygonDataImplCopyWith(
    _$PolygonDataImpl value,
    $Res Function(_$PolygonDataImpl) then,
  ) = __$$PolygonDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String type, List<List<List<List<double>>>> coordinates});
}

/// @nodoc
class __$$PolygonDataImplCopyWithImpl<$Res>
    extends _$PolygonDataCopyWithImpl<$Res, _$PolygonDataImpl>
    implements _$$PolygonDataImplCopyWith<$Res> {
  __$$PolygonDataImplCopyWithImpl(
    _$PolygonDataImpl _value,
    $Res Function(_$PolygonDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PolygonData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? coordinates = null}) {
    return _then(
      _$PolygonDataImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        coordinates: null == coordinates
            ? _value._coordinates
            : coordinates // ignore: cast_nullable_to_non_nullable
                  as List<List<List<List<double>>>>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PolygonDataImpl implements _PolygonData {
  const _$PolygonDataImpl({
    required this.type,
    required final List<List<List<List<double>>>> coordinates,
  }) : _coordinates = coordinates;

  factory _$PolygonDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PolygonDataImplFromJson(json);

  @override
  final String type;
  final List<List<List<List<double>>>> _coordinates;
  @override
  List<List<List<List<double>>>> get coordinates {
    if (_coordinates is EqualUnmodifiableListView) return _coordinates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_coordinates);
  }

  @override
  String toString() {
    return 'PolygonData(type: $type, coordinates: $coordinates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PolygonDataImpl &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(
              other._coordinates,
              _coordinates,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    const DeepCollectionEquality().hash(_coordinates),
  );

  /// Create a copy of PolygonData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PolygonDataImplCopyWith<_$PolygonDataImpl> get copyWith =>
      __$$PolygonDataImplCopyWithImpl<_$PolygonDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PolygonDataImplToJson(this);
  }
}

abstract class _PolygonData implements PolygonData {
  const factory _PolygonData({
    required final String type,
    required final List<List<List<List<double>>>> coordinates,
  }) = _$PolygonDataImpl;

  factory _PolygonData.fromJson(Map<String, dynamic> json) =
      _$PolygonDataImpl.fromJson;

  @override
  String get type;
  @override
  List<List<List<List<double>>>> get coordinates;

  /// Create a copy of PolygonData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PolygonDataImplCopyWith<_$PolygonDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
