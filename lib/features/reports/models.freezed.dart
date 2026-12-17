// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NamedId {

 String get id; String get name;
/// Create a copy of NamedId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedIdCopyWith<NamedId> get copyWith => _$NamedIdCopyWithImpl<NamedId>(this as NamedId, _$identity);

  /// Serializes this NamedId to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedId&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'NamedId(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $NamedIdCopyWith<$Res>  {
  factory $NamedIdCopyWith(NamedId value, $Res Function(NamedId) _then) = _$NamedIdCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$NamedIdCopyWithImpl<$Res>
    implements $NamedIdCopyWith<$Res> {
  _$NamedIdCopyWithImpl(this._self, this._then);

  final NamedId _self;
  final $Res Function(NamedId) _then;

/// Create a copy of NamedId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedId].
extension NamedIdPatterns on NamedId {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedId() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedId value)  $default,){
final _that = this;
switch (_that) {
case _NamedId():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedId value)?  $default,){
final _that = this;
switch (_that) {
case _NamedId() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamedId() when $default != null:
return $default(_that.id,_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _NamedId():
return $default(_that.id,_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _NamedId() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamedId implements NamedId {
  const _NamedId({required this.id, required this.name});
  factory _NamedId.fromJson(Map<String, dynamic> json) => _$NamedIdFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of NamedId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedIdCopyWith<_NamedId> get copyWith => __$NamedIdCopyWithImpl<_NamedId>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedIdToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedId&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'NamedId(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$NamedIdCopyWith<$Res> implements $NamedIdCopyWith<$Res> {
  factory _$NamedIdCopyWith(_NamedId value, $Res Function(_NamedId) _then) = __$NamedIdCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$NamedIdCopyWithImpl<$Res>
    implements _$NamedIdCopyWith<$Res> {
  __$NamedIdCopyWithImpl(this._self, this._then);

  final _NamedId _self;
  final $Res Function(_NamedId) _then;

/// Create a copy of NamedId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_NamedId(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WorkInput {

 String get title; String? get details; int get order;
/// Create a copy of WorkInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkInputCopyWith<WorkInput> get copyWith => _$WorkInputCopyWithImpl<WorkInput>(this as WorkInput, _$identity);

  /// Serializes this WorkInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkInput&&(identical(other.title, title) || other.title == title)&&(identical(other.details, details) || other.details == details)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,details,order);

@override
String toString() {
  return 'WorkInput(title: $title, details: $details, order: $order)';
}


}

/// @nodoc
abstract mixin class $WorkInputCopyWith<$Res>  {
  factory $WorkInputCopyWith(WorkInput value, $Res Function(WorkInput) _then) = _$WorkInputCopyWithImpl;
@useResult
$Res call({
 String title, String? details, int order
});




}
/// @nodoc
class _$WorkInputCopyWithImpl<$Res>
    implements $WorkInputCopyWith<$Res> {
  _$WorkInputCopyWithImpl(this._self, this._then);

  final WorkInput _self;
  final $Res Function(WorkInput) _then;

/// Create a copy of WorkInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? details = freezed,Object? order = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkInput].
extension WorkInputPatterns on WorkInput {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkInput() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkInput value)  $default,){
final _that = this;
switch (_that) {
case _WorkInput():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkInput value)?  $default,){
final _that = this;
switch (_that) {
case _WorkInput() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? details,  int order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkInput() when $default != null:
return $default(_that.title,_that.details,_that.order);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? details,  int order)  $default,) {final _that = this;
switch (_that) {
case _WorkInput():
return $default(_that.title,_that.details,_that.order);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? details,  int order)?  $default,) {final _that = this;
switch (_that) {
case _WorkInput() when $default != null:
return $default(_that.title,_that.details,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkInput implements WorkInput {
  const _WorkInput({this.title = '', this.details, this.order = 0});
  factory _WorkInput.fromJson(Map<String, dynamic> json) => _$WorkInputFromJson(json);

@override@JsonKey() final  String title;
@override final  String? details;
@override@JsonKey() final  int order;

/// Create a copy of WorkInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkInputCopyWith<_WorkInput> get copyWith => __$WorkInputCopyWithImpl<_WorkInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkInputToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkInput&&(identical(other.title, title) || other.title == title)&&(identical(other.details, details) || other.details == details)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,details,order);

@override
String toString() {
  return 'WorkInput(title: $title, details: $details, order: $order)';
}


}

/// @nodoc
abstract mixin class _$WorkInputCopyWith<$Res> implements $WorkInputCopyWith<$Res> {
  factory _$WorkInputCopyWith(_WorkInput value, $Res Function(_WorkInput) _then) = __$WorkInputCopyWithImpl;
@override @useResult
$Res call({
 String title, String? details, int order
});




}
/// @nodoc
class __$WorkInputCopyWithImpl<$Res>
    implements _$WorkInputCopyWith<$Res> {
  __$WorkInputCopyWithImpl(this._self, this._then);

  final _WorkInput _self;
  final $Res Function(_WorkInput) _then;

/// Create a copy of WorkInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? details = freezed,Object? order = null,}) {
  return _then(_WorkInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WorkerSelection {

@JsonKey(fromJson: workerSource, toJson: writeWorkerSource) WorkerSource get source; String? get id; String? get name; String? get trade;
/// Create a copy of WorkerSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkerSelectionCopyWith<WorkerSelection> get copyWith => _$WorkerSelectionCopyWithImpl<WorkerSelection>(this as WorkerSelection, _$identity);

  /// Serializes this WorkerSelection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkerSelection&&(identical(other.source, source) || other.source == source)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.trade, trade) || other.trade == trade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,source,id,name,trade);

@override
String toString() {
  return 'WorkerSelection(source: $source, id: $id, name: $name, trade: $trade)';
}


}

/// @nodoc
abstract mixin class $WorkerSelectionCopyWith<$Res>  {
  factory $WorkerSelectionCopyWith(WorkerSelection value, $Res Function(WorkerSelection) _then) = _$WorkerSelectionCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: workerSource, toJson: writeWorkerSource) WorkerSource source, String? id, String? name, String? trade
});




}
/// @nodoc
class _$WorkerSelectionCopyWithImpl<$Res>
    implements $WorkerSelectionCopyWith<$Res> {
  _$WorkerSelectionCopyWithImpl(this._self, this._then);

  final WorkerSelection _self;
  final $Res Function(WorkerSelection) _then;

/// Create a copy of WorkerSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? id = freezed,Object? name = freezed,Object? trade = freezed,}) {
  return _then(_self.copyWith(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as WorkerSource,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,trade: freezed == trade ? _self.trade : trade // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkerSelection].
extension WorkerSelectionPatterns on WorkerSelection {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkerSelection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkerSelection() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkerSelection value)  $default,){
final _that = this;
switch (_that) {
case _WorkerSelection():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkerSelection value)?  $default,){
final _that = this;
switch (_that) {
case _WorkerSelection() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: workerSource, toJson: writeWorkerSource)  WorkerSource source,  String? id,  String? name,  String? trade)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkerSelection() when $default != null:
return $default(_that.source,_that.id,_that.name,_that.trade);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: workerSource, toJson: writeWorkerSource)  WorkerSource source,  String? id,  String? name,  String? trade)  $default,) {final _that = this;
switch (_that) {
case _WorkerSelection():
return $default(_that.source,_that.id,_that.name,_that.trade);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: workerSource, toJson: writeWorkerSource)  WorkerSource source,  String? id,  String? name,  String? trade)?  $default,) {final _that = this;
switch (_that) {
case _WorkerSelection() when $default != null:
return $default(_that.source,_that.id,_that.name,_that.trade);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkerSelection implements WorkerSelection {
  const _WorkerSelection({@JsonKey(fromJson: workerSource, toJson: writeWorkerSource) required this.source, this.id, this.name, this.trade});
  factory _WorkerSelection.fromJson(Map<String, dynamic> json) => _$WorkerSelectionFromJson(json);

@override@JsonKey(fromJson: workerSource, toJson: writeWorkerSource) final  WorkerSource source;
@override final  String? id;
@override final  String? name;
@override final  String? trade;

/// Create a copy of WorkerSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkerSelectionCopyWith<_WorkerSelection> get copyWith => __$WorkerSelectionCopyWithImpl<_WorkerSelection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkerSelectionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkerSelection&&(identical(other.source, source) || other.source == source)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.trade, trade) || other.trade == trade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,source,id,name,trade);

@override
String toString() {
  return 'WorkerSelection(source: $source, id: $id, name: $name, trade: $trade)';
}


}

/// @nodoc
abstract mixin class _$WorkerSelectionCopyWith<$Res> implements $WorkerSelectionCopyWith<$Res> {
  factory _$WorkerSelectionCopyWith(_WorkerSelection value, $Res Function(_WorkerSelection) _then) = __$WorkerSelectionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: workerSource, toJson: writeWorkerSource) WorkerSource source, String? id, String? name, String? trade
});




}
/// @nodoc
class __$WorkerSelectionCopyWithImpl<$Res>
    implements _$WorkerSelectionCopyWith<$Res> {
  __$WorkerSelectionCopyWithImpl(this._self, this._then);

  final _WorkerSelection _self;
  final $Res Function(_WorkerSelection) _then;

/// Create a copy of WorkerSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? id = freezed,Object? name = freezed,Object? trade = freezed,}) {
  return _then(_WorkerSelection(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as WorkerSource,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,trade: freezed == trade ? _self.trade : trade // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MaterialInput {

 String get name; double? get quantity; String? get unit;
/// Create a copy of MaterialInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialInputCopyWith<MaterialInput> get copyWith => _$MaterialInputCopyWithImpl<MaterialInput>(this as MaterialInput, _$identity);

  /// Serializes this MaterialInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaterialInput&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,quantity,unit);

@override
String toString() {
  return 'MaterialInput(name: $name, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $MaterialInputCopyWith<$Res>  {
  factory $MaterialInputCopyWith(MaterialInput value, $Res Function(MaterialInput) _then) = _$MaterialInputCopyWithImpl;
@useResult
$Res call({
 String name, double? quantity, String? unit
});




}
/// @nodoc
class _$MaterialInputCopyWithImpl<$Res>
    implements $MaterialInputCopyWith<$Res> {
  _$MaterialInputCopyWithImpl(this._self, this._then);

  final MaterialInput _self;
  final $Res Function(MaterialInput) _then;

/// Create a copy of MaterialInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MaterialInput].
extension MaterialInputPatterns on MaterialInput {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaterialInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaterialInput() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaterialInput value)  $default,){
final _that = this;
switch (_that) {
case _MaterialInput():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaterialInput value)?  $default,){
final _that = this;
switch (_that) {
case _MaterialInput() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double? quantity,  String? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaterialInput() when $default != null:
return $default(_that.name,_that.quantity,_that.unit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double? quantity,  String? unit)  $default,) {final _that = this;
switch (_that) {
case _MaterialInput():
return $default(_that.name,_that.quantity,_that.unit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double? quantity,  String? unit)?  $default,) {final _that = this;
switch (_that) {
case _MaterialInput() when $default != null:
return $default(_that.name,_that.quantity,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaterialInput implements MaterialInput {
  const _MaterialInput({this.name = '', this.quantity, this.unit});
  factory _MaterialInput.fromJson(Map<String, dynamic> json) => _$MaterialInputFromJson(json);

@override@JsonKey() final  String name;
@override final  double? quantity;
@override final  String? unit;

/// Create a copy of MaterialInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialInputCopyWith<_MaterialInput> get copyWith => __$MaterialInputCopyWithImpl<_MaterialInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialInputToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialInput&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,quantity,unit);

@override
String toString() {
  return 'MaterialInput(name: $name, quantity: $quantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$MaterialInputCopyWith<$Res> implements $MaterialInputCopyWith<$Res> {
  factory _$MaterialInputCopyWith(_MaterialInput value, $Res Function(_MaterialInput) _then) = __$MaterialInputCopyWithImpl;
@override @useResult
$Res call({
 String name, double? quantity, String? unit
});




}
/// @nodoc
class __$MaterialInputCopyWithImpl<$Res>
    implements _$MaterialInputCopyWith<$Res> {
  __$MaterialInputCopyWithImpl(this._self, this._then);

  final _MaterialInput _self;
  final $Res Function(_MaterialInput) _then;

/// Create a copy of MaterialInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? quantity = freezed,Object? unit = freezed,}) {
  return _then(_MaterialInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$IssueInput {

 String get title; String? get details;@JsonKey(fromJson: parseSeverity, toJson: writeSeverity) Severity? get severity;@JsonKey(fromJson: issueStatus, toJson: writeIssueStatus) IssueStatus get status;
/// Create a copy of IssueInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssueInputCopyWith<IssueInput> get copyWith => _$IssueInputCopyWithImpl<IssueInput>(this as IssueInput, _$identity);

  /// Serializes this IssueInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssueInput&&(identical(other.title, title) || other.title == title)&&(identical(other.details, details) || other.details == details)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,details,severity,status);

@override
String toString() {
  return 'IssueInput(title: $title, details: $details, severity: $severity, status: $status)';
}


}

/// @nodoc
abstract mixin class $IssueInputCopyWith<$Res>  {
  factory $IssueInputCopyWith(IssueInput value, $Res Function(IssueInput) _then) = _$IssueInputCopyWithImpl;
@useResult
$Res call({
 String title, String? details,@JsonKey(fromJson: parseSeverity, toJson: writeSeverity) Severity? severity,@JsonKey(fromJson: issueStatus, toJson: writeIssueStatus) IssueStatus status
});




}
/// @nodoc
class _$IssueInputCopyWithImpl<$Res>
    implements $IssueInputCopyWith<$Res> {
  _$IssueInputCopyWithImpl(this._self, this._then);

  final IssueInput _self;
  final $Res Function(IssueInput) _then;

/// Create a copy of IssueInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? details = freezed,Object? severity = freezed,Object? status = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,severity: freezed == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as Severity?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IssueStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [IssueInput].
extension IssueInputPatterns on IssueInput {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssueInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssueInput() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssueInput value)  $default,){
final _that = this;
switch (_that) {
case _IssueInput():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssueInput value)?  $default,){
final _that = this;
switch (_that) {
case _IssueInput() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? details, @JsonKey(fromJson: parseSeverity, toJson: writeSeverity)  Severity? severity, @JsonKey(fromJson: issueStatus, toJson: writeIssueStatus)  IssueStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssueInput() when $default != null:
return $default(_that.title,_that.details,_that.severity,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? details, @JsonKey(fromJson: parseSeverity, toJson: writeSeverity)  Severity? severity, @JsonKey(fromJson: issueStatus, toJson: writeIssueStatus)  IssueStatus status)  $default,) {final _that = this;
switch (_that) {
case _IssueInput():
return $default(_that.title,_that.details,_that.severity,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? details, @JsonKey(fromJson: parseSeverity, toJson: writeSeverity)  Severity? severity, @JsonKey(fromJson: issueStatus, toJson: writeIssueStatus)  IssueStatus status)?  $default,) {final _that = this;
switch (_that) {
case _IssueInput() when $default != null:
return $default(_that.title,_that.details,_that.severity,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssueInput implements IssueInput {
  const _IssueInput({this.title = '', this.details, @JsonKey(fromJson: parseSeverity, toJson: writeSeverity) this.severity, @JsonKey(fromJson: issueStatus, toJson: writeIssueStatus) this.status = IssueStatus.open});
  factory _IssueInput.fromJson(Map<String, dynamic> json) => _$IssueInputFromJson(json);

@override@JsonKey() final  String title;
@override final  String? details;
@override@JsonKey(fromJson: parseSeverity, toJson: writeSeverity) final  Severity? severity;
@override@JsonKey(fromJson: issueStatus, toJson: writeIssueStatus) final  IssueStatus status;

/// Create a copy of IssueInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssueInputCopyWith<_IssueInput> get copyWith => __$IssueInputCopyWithImpl<_IssueInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssueInputToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssueInput&&(identical(other.title, title) || other.title == title)&&(identical(other.details, details) || other.details == details)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,details,severity,status);

@override
String toString() {
  return 'IssueInput(title: $title, details: $details, severity: $severity, status: $status)';
}


}

/// @nodoc
abstract mixin class _$IssueInputCopyWith<$Res> implements $IssueInputCopyWith<$Res> {
  factory _$IssueInputCopyWith(_IssueInput value, $Res Function(_IssueInput) _then) = __$IssueInputCopyWithImpl;
@override @useResult
$Res call({
 String title, String? details,@JsonKey(fromJson: parseSeverity, toJson: writeSeverity) Severity? severity,@JsonKey(fromJson: issueStatus, toJson: writeIssueStatus) IssueStatus status
});




}
/// @nodoc
class __$IssueInputCopyWithImpl<$Res>
    implements _$IssueInputCopyWith<$Res> {
  __$IssueInputCopyWithImpl(this._self, this._then);

  final _IssueInput _self;
  final $Res Function(_IssueInput) _then;

/// Create a copy of IssueInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? details = freezed,Object? severity = freezed,Object? status = null,}) {
  return _then(_IssueInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,severity: freezed == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as Severity?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IssueStatus,
  ));
}


}


/// @nodoc
mixin _$DraftInput {

 String get reportDate; int? get manpowerCount; String? get weather; String? get generalNotes; List<WorkInput> get workItems; List<WorkerSelection> get workers; List<MaterialInput> get materials; List<IssueInput> get issues;
/// Create a copy of DraftInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftInputCopyWith<DraftInput> get copyWith => _$DraftInputCopyWithImpl<DraftInput>(this as DraftInput, _$identity);

  /// Serializes this DraftInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftInput&&(identical(other.reportDate, reportDate) || other.reportDate == reportDate)&&(identical(other.manpowerCount, manpowerCount) || other.manpowerCount == manpowerCount)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.generalNotes, generalNotes) || other.generalNotes == generalNotes)&&const DeepCollectionEquality().equals(other.workItems, workItems)&&const DeepCollectionEquality().equals(other.workers, workers)&&const DeepCollectionEquality().equals(other.materials, materials)&&const DeepCollectionEquality().equals(other.issues, issues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reportDate,manpowerCount,weather,generalNotes,const DeepCollectionEquality().hash(workItems),const DeepCollectionEquality().hash(workers),const DeepCollectionEquality().hash(materials),const DeepCollectionEquality().hash(issues));

@override
String toString() {
  return 'DraftInput(reportDate: $reportDate, manpowerCount: $manpowerCount, weather: $weather, generalNotes: $generalNotes, workItems: $workItems, workers: $workers, materials: $materials, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $DraftInputCopyWith<$Res>  {
  factory $DraftInputCopyWith(DraftInput value, $Res Function(DraftInput) _then) = _$DraftInputCopyWithImpl;
@useResult
$Res call({
 String reportDate, int? manpowerCount, String? weather, String? generalNotes, List<WorkInput> workItems, List<WorkerSelection> workers, List<MaterialInput> materials, List<IssueInput> issues
});




}
/// @nodoc
class _$DraftInputCopyWithImpl<$Res>
    implements $DraftInputCopyWith<$Res> {
  _$DraftInputCopyWithImpl(this._self, this._then);

  final DraftInput _self;
  final $Res Function(DraftInput) _then;

/// Create a copy of DraftInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reportDate = null,Object? manpowerCount = freezed,Object? weather = freezed,Object? generalNotes = freezed,Object? workItems = null,Object? workers = null,Object? materials = null,Object? issues = null,}) {
  return _then(_self.copyWith(
reportDate: null == reportDate ? _self.reportDate : reportDate // ignore: cast_nullable_to_non_nullable
as String,manpowerCount: freezed == manpowerCount ? _self.manpowerCount : manpowerCount // ignore: cast_nullable_to_non_nullable
as int?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,generalNotes: freezed == generalNotes ? _self.generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as String?,workItems: null == workItems ? _self.workItems : workItems // ignore: cast_nullable_to_non_nullable
as List<WorkInput>,workers: null == workers ? _self.workers : workers // ignore: cast_nullable_to_non_nullable
as List<WorkerSelection>,materials: null == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialInput>,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<IssueInput>,
  ));
}

}


/// Adds pattern-matching-related methods to [DraftInput].
extension DraftInputPatterns on DraftInput {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DraftInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DraftInput() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DraftInput value)  $default,){
final _that = this;
switch (_that) {
case _DraftInput():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DraftInput value)?  $default,){
final _that = this;
switch (_that) {
case _DraftInput() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reportDate,  int? manpowerCount,  String? weather,  String? generalNotes,  List<WorkInput> workItems,  List<WorkerSelection> workers,  List<MaterialInput> materials,  List<IssueInput> issues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DraftInput() when $default != null:
return $default(_that.reportDate,_that.manpowerCount,_that.weather,_that.generalNotes,_that.workItems,_that.workers,_that.materials,_that.issues);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reportDate,  int? manpowerCount,  String? weather,  String? generalNotes,  List<WorkInput> workItems,  List<WorkerSelection> workers,  List<MaterialInput> materials,  List<IssueInput> issues)  $default,) {final _that = this;
switch (_that) {
case _DraftInput():
return $default(_that.reportDate,_that.manpowerCount,_that.weather,_that.generalNotes,_that.workItems,_that.workers,_that.materials,_that.issues);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reportDate,  int? manpowerCount,  String? weather,  String? generalNotes,  List<WorkInput> workItems,  List<WorkerSelection> workers,  List<MaterialInput> materials,  List<IssueInput> issues)?  $default,) {final _that = this;
switch (_that) {
case _DraftInput() when $default != null:
return $default(_that.reportDate,_that.manpowerCount,_that.weather,_that.generalNotes,_that.workItems,_that.workers,_that.materials,_that.issues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DraftInput extends DraftInput {
  const _DraftInput({required this.reportDate, this.manpowerCount, this.weather, this.generalNotes, final  List<WorkInput> workItems = const [], final  List<WorkerSelection> workers = const [], final  List<MaterialInput> materials = const [], final  List<IssueInput> issues = const []}): _workItems = workItems,_workers = workers,_materials = materials,_issues = issues,super._();
  factory _DraftInput.fromJson(Map<String, dynamic> json) => _$DraftInputFromJson(json);

@override final  String reportDate;
@override final  int? manpowerCount;
@override final  String? weather;
@override final  String? generalNotes;
 final  List<WorkInput> _workItems;
@override@JsonKey() List<WorkInput> get workItems {
  if (_workItems is EqualUnmodifiableListView) return _workItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workItems);
}

 final  List<WorkerSelection> _workers;
@override@JsonKey() List<WorkerSelection> get workers {
  if (_workers is EqualUnmodifiableListView) return _workers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workers);
}

 final  List<MaterialInput> _materials;
@override@JsonKey() List<MaterialInput> get materials {
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_materials);
}

 final  List<IssueInput> _issues;
@override@JsonKey() List<IssueInput> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of DraftInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DraftInputCopyWith<_DraftInput> get copyWith => __$DraftInputCopyWithImpl<_DraftInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DraftInputToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftInput&&(identical(other.reportDate, reportDate) || other.reportDate == reportDate)&&(identical(other.manpowerCount, manpowerCount) || other.manpowerCount == manpowerCount)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.generalNotes, generalNotes) || other.generalNotes == generalNotes)&&const DeepCollectionEquality().equals(other._workItems, _workItems)&&const DeepCollectionEquality().equals(other._workers, _workers)&&const DeepCollectionEquality().equals(other._materials, _materials)&&const DeepCollectionEquality().equals(other._issues, _issues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reportDate,manpowerCount,weather,generalNotes,const DeepCollectionEquality().hash(_workItems),const DeepCollectionEquality().hash(_workers),const DeepCollectionEquality().hash(_materials),const DeepCollectionEquality().hash(_issues));

@override
String toString() {
  return 'DraftInput(reportDate: $reportDate, manpowerCount: $manpowerCount, weather: $weather, generalNotes: $generalNotes, workItems: $workItems, workers: $workers, materials: $materials, issues: $issues)';
}


}

/// @nodoc
abstract mixin class _$DraftInputCopyWith<$Res> implements $DraftInputCopyWith<$Res> {
  factory _$DraftInputCopyWith(_DraftInput value, $Res Function(_DraftInput) _then) = __$DraftInputCopyWithImpl;
@override @useResult
$Res call({
 String reportDate, int? manpowerCount, String? weather, String? generalNotes, List<WorkInput> workItems, List<WorkerSelection> workers, List<MaterialInput> materials, List<IssueInput> issues
});




}
/// @nodoc
class __$DraftInputCopyWithImpl<$Res>
    implements _$DraftInputCopyWith<$Res> {
  __$DraftInputCopyWithImpl(this._self, this._then);

  final _DraftInput _self;
  final $Res Function(_DraftInput) _then;

/// Create a copy of DraftInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reportDate = null,Object? manpowerCount = freezed,Object? weather = freezed,Object? generalNotes = freezed,Object? workItems = null,Object? workers = null,Object? materials = null,Object? issues = null,}) {
  return _then(_DraftInput(
reportDate: null == reportDate ? _self.reportDate : reportDate // ignore: cast_nullable_to_non_nullable
as String,manpowerCount: freezed == manpowerCount ? _self.manpowerCount : manpowerCount // ignore: cast_nullable_to_non_nullable
as int?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,generalNotes: freezed == generalNotes ? _self.generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as String?,workItems: null == workItems ? _self._workItems : workItems // ignore: cast_nullable_to_non_nullable
as List<WorkInput>,workers: null == workers ? _self._workers : workers // ignore: cast_nullable_to_non_nullable
as List<WorkerSelection>,materials: null == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialInput>,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<IssueInput>,
  ));
}


}


/// @nodoc
mixin _$ReportRow {

 String get id; String get projectId; String get projectName; String get engineerId; String? get subcontractorId; String get reportDate;@JsonKey(fromJson: reportStatus, toJson: writeReportStatus) ReportStatus get status; int get manpowerCount; String get revision;
/// Create a copy of ReportRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportRowCopyWith<ReportRow> get copyWith => _$ReportRowCopyWithImpl<ReportRow>(this as ReportRow, _$identity);

  /// Serializes this ReportRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportRow&&(identical(other.id, id) || other.id == id)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.engineerId, engineerId) || other.engineerId == engineerId)&&(identical(other.subcontractorId, subcontractorId) || other.subcontractorId == subcontractorId)&&(identical(other.reportDate, reportDate) || other.reportDate == reportDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.manpowerCount, manpowerCount) || other.manpowerCount == manpowerCount)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,projectId,projectName,engineerId,subcontractorId,reportDate,status,manpowerCount,revision);

@override
String toString() {
  return 'ReportRow(id: $id, projectId: $projectId, projectName: $projectName, engineerId: $engineerId, subcontractorId: $subcontractorId, reportDate: $reportDate, status: $status, manpowerCount: $manpowerCount, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $ReportRowCopyWith<$Res>  {
  factory $ReportRowCopyWith(ReportRow value, $Res Function(ReportRow) _then) = _$ReportRowCopyWithImpl;
@useResult
$Res call({
 String id, String projectId, String projectName, String engineerId, String? subcontractorId, String reportDate,@JsonKey(fromJson: reportStatus, toJson: writeReportStatus) ReportStatus status, int manpowerCount, String revision
});




}
/// @nodoc
class _$ReportRowCopyWithImpl<$Res>
    implements $ReportRowCopyWith<$Res> {
  _$ReportRowCopyWithImpl(this._self, this._then);

  final ReportRow _self;
  final $Res Function(ReportRow) _then;

/// Create a copy of ReportRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? projectId = null,Object? projectName = null,Object? engineerId = null,Object? subcontractorId = freezed,Object? reportDate = null,Object? status = null,Object? manpowerCount = null,Object? revision = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,engineerId: null == engineerId ? _self.engineerId : engineerId // ignore: cast_nullable_to_non_nullable
as String,subcontractorId: freezed == subcontractorId ? _self.subcontractorId : subcontractorId // ignore: cast_nullable_to_non_nullable
as String?,reportDate: null == reportDate ? _self.reportDate : reportDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportStatus,manpowerCount: null == manpowerCount ? _self.manpowerCount : manpowerCount // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportRow].
extension ReportRowPatterns on ReportRow {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportRow() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportRow value)  $default,){
final _that = this;
switch (_that) {
case _ReportRow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportRow value)?  $default,){
final _that = this;
switch (_that) {
case _ReportRow() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String projectId,  String projectName,  String engineerId,  String? subcontractorId,  String reportDate, @JsonKey(fromJson: reportStatus, toJson: writeReportStatus)  ReportStatus status,  int manpowerCount,  String revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportRow() when $default != null:
return $default(_that.id,_that.projectId,_that.projectName,_that.engineerId,_that.subcontractorId,_that.reportDate,_that.status,_that.manpowerCount,_that.revision);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String projectId,  String projectName,  String engineerId,  String? subcontractorId,  String reportDate, @JsonKey(fromJson: reportStatus, toJson: writeReportStatus)  ReportStatus status,  int manpowerCount,  String revision)  $default,) {final _that = this;
switch (_that) {
case _ReportRow():
return $default(_that.id,_that.projectId,_that.projectName,_that.engineerId,_that.subcontractorId,_that.reportDate,_that.status,_that.manpowerCount,_that.revision);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String projectId,  String projectName,  String engineerId,  String? subcontractorId,  String reportDate, @JsonKey(fromJson: reportStatus, toJson: writeReportStatus)  ReportStatus status,  int manpowerCount,  String revision)?  $default,) {final _that = this;
switch (_that) {
case _ReportRow() when $default != null:
return $default(_that.id,_that.projectId,_that.projectName,_that.engineerId,_that.subcontractorId,_that.reportDate,_that.status,_that.manpowerCount,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportRow implements ReportRow {
  const _ReportRow({required this.id, required this.projectId, required this.projectName, required this.engineerId, this.subcontractorId, required this.reportDate, @JsonKey(fromJson: reportStatus, toJson: writeReportStatus) required this.status, required this.manpowerCount, required this.revision});
  factory _ReportRow.fromJson(Map<String, dynamic> json) => _$ReportRowFromJson(json);

@override final  String id;
@override final  String projectId;
@override final  String projectName;
@override final  String engineerId;
@override final  String? subcontractorId;
@override final  String reportDate;
@override@JsonKey(fromJson: reportStatus, toJson: writeReportStatus) final  ReportStatus status;
@override final  int manpowerCount;
@override final  String revision;

/// Create a copy of ReportRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportRowCopyWith<_ReportRow> get copyWith => __$ReportRowCopyWithImpl<_ReportRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportRow&&(identical(other.id, id) || other.id == id)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.engineerId, engineerId) || other.engineerId == engineerId)&&(identical(other.subcontractorId, subcontractorId) || other.subcontractorId == subcontractorId)&&(identical(other.reportDate, reportDate) || other.reportDate == reportDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.manpowerCount, manpowerCount) || other.manpowerCount == manpowerCount)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,projectId,projectName,engineerId,subcontractorId,reportDate,status,manpowerCount,revision);

@override
String toString() {
  return 'ReportRow(id: $id, projectId: $projectId, projectName: $projectName, engineerId: $engineerId, subcontractorId: $subcontractorId, reportDate: $reportDate, status: $status, manpowerCount: $manpowerCount, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$ReportRowCopyWith<$Res> implements $ReportRowCopyWith<$Res> {
  factory _$ReportRowCopyWith(_ReportRow value, $Res Function(_ReportRow) _then) = __$ReportRowCopyWithImpl;
@override @useResult
$Res call({
 String id, String projectId, String projectName, String engineerId, String? subcontractorId, String reportDate,@JsonKey(fromJson: reportStatus, toJson: writeReportStatus) ReportStatus status, int manpowerCount, String revision
});




}
/// @nodoc
class __$ReportRowCopyWithImpl<$Res>
    implements _$ReportRowCopyWith<$Res> {
  __$ReportRowCopyWithImpl(this._self, this._then);

  final _ReportRow _self;
  final $Res Function(_ReportRow) _then;

/// Create a copy of ReportRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? projectId = null,Object? projectName = null,Object? engineerId = null,Object? subcontractorId = freezed,Object? reportDate = null,Object? status = null,Object? manpowerCount = null,Object? revision = null,}) {
  return _then(_ReportRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,engineerId: null == engineerId ? _self.engineerId : engineerId // ignore: cast_nullable_to_non_nullable
as String,subcontractorId: freezed == subcontractorId ? _self.subcontractorId : subcontractorId // ignore: cast_nullable_to_non_nullable
as String?,reportDate: null == reportDate ? _self.reportDate : reportDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportStatus,manpowerCount: null == manpowerCount ? _self.manpowerCount : manpowerCount // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReportDetail {

 ReportRow get report; String? get weather; String? get generalNotes; String? get submittedAtUtc; String? get approvedAtUtc; String? get lastRejectedAtUtc; String? get lastRejectionReason; List<WorkInput> get workItems; List<WorkerSelection> get workers; List<MaterialInput> get materials; List<IssueInput> get issues; List<String> get attachmentIds;
/// Create a copy of ReportDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportDetailCopyWith<ReportDetail> get copyWith => _$ReportDetailCopyWithImpl<ReportDetail>(this as ReportDetail, _$identity);

  /// Serializes this ReportDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportDetail&&(identical(other.report, report) || other.report == report)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.generalNotes, generalNotes) || other.generalNotes == generalNotes)&&(identical(other.submittedAtUtc, submittedAtUtc) || other.submittedAtUtc == submittedAtUtc)&&(identical(other.approvedAtUtc, approvedAtUtc) || other.approvedAtUtc == approvedAtUtc)&&(identical(other.lastRejectedAtUtc, lastRejectedAtUtc) || other.lastRejectedAtUtc == lastRejectedAtUtc)&&(identical(other.lastRejectionReason, lastRejectionReason) || other.lastRejectionReason == lastRejectionReason)&&const DeepCollectionEquality().equals(other.workItems, workItems)&&const DeepCollectionEquality().equals(other.workers, workers)&&const DeepCollectionEquality().equals(other.materials, materials)&&const DeepCollectionEquality().equals(other.issues, issues)&&const DeepCollectionEquality().equals(other.attachmentIds, attachmentIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,report,weather,generalNotes,submittedAtUtc,approvedAtUtc,lastRejectedAtUtc,lastRejectionReason,const DeepCollectionEquality().hash(workItems),const DeepCollectionEquality().hash(workers),const DeepCollectionEquality().hash(materials),const DeepCollectionEquality().hash(issues),const DeepCollectionEquality().hash(attachmentIds));

@override
String toString() {
  return 'ReportDetail(report: $report, weather: $weather, generalNotes: $generalNotes, submittedAtUtc: $submittedAtUtc, approvedAtUtc: $approvedAtUtc, lastRejectedAtUtc: $lastRejectedAtUtc, lastRejectionReason: $lastRejectionReason, workItems: $workItems, workers: $workers, materials: $materials, issues: $issues, attachmentIds: $attachmentIds)';
}


}

/// @nodoc
abstract mixin class $ReportDetailCopyWith<$Res>  {
  factory $ReportDetailCopyWith(ReportDetail value, $Res Function(ReportDetail) _then) = _$ReportDetailCopyWithImpl;
@useResult
$Res call({
 ReportRow report, String? weather, String? generalNotes, String? submittedAtUtc, String? approvedAtUtc, String? lastRejectedAtUtc, String? lastRejectionReason, List<WorkInput> workItems, List<WorkerSelection> workers, List<MaterialInput> materials, List<IssueInput> issues, List<String> attachmentIds
});


$ReportRowCopyWith<$Res> get report;

}
/// @nodoc
class _$ReportDetailCopyWithImpl<$Res>
    implements $ReportDetailCopyWith<$Res> {
  _$ReportDetailCopyWithImpl(this._self, this._then);

  final ReportDetail _self;
  final $Res Function(ReportDetail) _then;

/// Create a copy of ReportDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? report = null,Object? weather = freezed,Object? generalNotes = freezed,Object? submittedAtUtc = freezed,Object? approvedAtUtc = freezed,Object? lastRejectedAtUtc = freezed,Object? lastRejectionReason = freezed,Object? workItems = null,Object? workers = null,Object? materials = null,Object? issues = null,Object? attachmentIds = null,}) {
  return _then(_self.copyWith(
report: null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as ReportRow,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,generalNotes: freezed == generalNotes ? _self.generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as String?,submittedAtUtc: freezed == submittedAtUtc ? _self.submittedAtUtc : submittedAtUtc // ignore: cast_nullable_to_non_nullable
as String?,approvedAtUtc: freezed == approvedAtUtc ? _self.approvedAtUtc : approvedAtUtc // ignore: cast_nullable_to_non_nullable
as String?,lastRejectedAtUtc: freezed == lastRejectedAtUtc ? _self.lastRejectedAtUtc : lastRejectedAtUtc // ignore: cast_nullable_to_non_nullable
as String?,lastRejectionReason: freezed == lastRejectionReason ? _self.lastRejectionReason : lastRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,workItems: null == workItems ? _self.workItems : workItems // ignore: cast_nullable_to_non_nullable
as List<WorkInput>,workers: null == workers ? _self.workers : workers // ignore: cast_nullable_to_non_nullable
as List<WorkerSelection>,materials: null == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialInput>,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<IssueInput>,attachmentIds: null == attachmentIds ? _self.attachmentIds : attachmentIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of ReportDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportRowCopyWith<$Res> get report {
  
  return $ReportRowCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReportDetail].
extension ReportDetailPatterns on ReportDetail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportDetail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportDetail value)  $default,){
final _that = this;
switch (_that) {
case _ReportDetail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ReportDetail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReportRow report,  String? weather,  String? generalNotes,  String? submittedAtUtc,  String? approvedAtUtc,  String? lastRejectedAtUtc,  String? lastRejectionReason,  List<WorkInput> workItems,  List<WorkerSelection> workers,  List<MaterialInput> materials,  List<IssueInput> issues,  List<String> attachmentIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportDetail() when $default != null:
return $default(_that.report,_that.weather,_that.generalNotes,_that.submittedAtUtc,_that.approvedAtUtc,_that.lastRejectedAtUtc,_that.lastRejectionReason,_that.workItems,_that.workers,_that.materials,_that.issues,_that.attachmentIds);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReportRow report,  String? weather,  String? generalNotes,  String? submittedAtUtc,  String? approvedAtUtc,  String? lastRejectedAtUtc,  String? lastRejectionReason,  List<WorkInput> workItems,  List<WorkerSelection> workers,  List<MaterialInput> materials,  List<IssueInput> issues,  List<String> attachmentIds)  $default,) {final _that = this;
switch (_that) {
case _ReportDetail():
return $default(_that.report,_that.weather,_that.generalNotes,_that.submittedAtUtc,_that.approvedAtUtc,_that.lastRejectedAtUtc,_that.lastRejectionReason,_that.workItems,_that.workers,_that.materials,_that.issues,_that.attachmentIds);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReportRow report,  String? weather,  String? generalNotes,  String? submittedAtUtc,  String? approvedAtUtc,  String? lastRejectedAtUtc,  String? lastRejectionReason,  List<WorkInput> workItems,  List<WorkerSelection> workers,  List<MaterialInput> materials,  List<IssueInput> issues,  List<String> attachmentIds)?  $default,) {final _that = this;
switch (_that) {
case _ReportDetail() when $default != null:
return $default(_that.report,_that.weather,_that.generalNotes,_that.submittedAtUtc,_that.approvedAtUtc,_that.lastRejectedAtUtc,_that.lastRejectionReason,_that.workItems,_that.workers,_that.materials,_that.issues,_that.attachmentIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportDetail extends ReportDetail {
  const _ReportDetail({required this.report, this.weather, this.generalNotes, this.submittedAtUtc, this.approvedAtUtc, this.lastRejectedAtUtc, this.lastRejectionReason, required final  List<WorkInput> workItems, required final  List<WorkerSelection> workers, required final  List<MaterialInput> materials, required final  List<IssueInput> issues, required final  List<String> attachmentIds}): _workItems = workItems,_workers = workers,_materials = materials,_issues = issues,_attachmentIds = attachmentIds,super._();
  factory _ReportDetail.fromJson(Map<String, dynamic> json) => _$ReportDetailFromJson(json);

@override final  ReportRow report;
@override final  String? weather;
@override final  String? generalNotes;
@override final  String? submittedAtUtc;
@override final  String? approvedAtUtc;
@override final  String? lastRejectedAtUtc;
@override final  String? lastRejectionReason;
 final  List<WorkInput> _workItems;
@override List<WorkInput> get workItems {
  if (_workItems is EqualUnmodifiableListView) return _workItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workItems);
}

 final  List<WorkerSelection> _workers;
@override List<WorkerSelection> get workers {
  if (_workers is EqualUnmodifiableListView) return _workers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workers);
}

 final  List<MaterialInput> _materials;
@override List<MaterialInput> get materials {
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_materials);
}

 final  List<IssueInput> _issues;
@override List<IssueInput> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

 final  List<String> _attachmentIds;
@override List<String> get attachmentIds {
  if (_attachmentIds is EqualUnmodifiableListView) return _attachmentIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachmentIds);
}


/// Create a copy of ReportDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportDetailCopyWith<_ReportDetail> get copyWith => __$ReportDetailCopyWithImpl<_ReportDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportDetail&&(identical(other.report, report) || other.report == report)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.generalNotes, generalNotes) || other.generalNotes == generalNotes)&&(identical(other.submittedAtUtc, submittedAtUtc) || other.submittedAtUtc == submittedAtUtc)&&(identical(other.approvedAtUtc, approvedAtUtc) || other.approvedAtUtc == approvedAtUtc)&&(identical(other.lastRejectedAtUtc, lastRejectedAtUtc) || other.lastRejectedAtUtc == lastRejectedAtUtc)&&(identical(other.lastRejectionReason, lastRejectionReason) || other.lastRejectionReason == lastRejectionReason)&&const DeepCollectionEquality().equals(other._workItems, _workItems)&&const DeepCollectionEquality().equals(other._workers, _workers)&&const DeepCollectionEquality().equals(other._materials, _materials)&&const DeepCollectionEquality().equals(other._issues, _issues)&&const DeepCollectionEquality().equals(other._attachmentIds, _attachmentIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,report,weather,generalNotes,submittedAtUtc,approvedAtUtc,lastRejectedAtUtc,lastRejectionReason,const DeepCollectionEquality().hash(_workItems),const DeepCollectionEquality().hash(_workers),const DeepCollectionEquality().hash(_materials),const DeepCollectionEquality().hash(_issues),const DeepCollectionEquality().hash(_attachmentIds));

@override
String toString() {
  return 'ReportDetail(report: $report, weather: $weather, generalNotes: $generalNotes, submittedAtUtc: $submittedAtUtc, approvedAtUtc: $approvedAtUtc, lastRejectedAtUtc: $lastRejectedAtUtc, lastRejectionReason: $lastRejectionReason, workItems: $workItems, workers: $workers, materials: $materials, issues: $issues, attachmentIds: $attachmentIds)';
}


}

/// @nodoc
abstract mixin class _$ReportDetailCopyWith<$Res> implements $ReportDetailCopyWith<$Res> {
  factory _$ReportDetailCopyWith(_ReportDetail value, $Res Function(_ReportDetail) _then) = __$ReportDetailCopyWithImpl;
@override @useResult
$Res call({
 ReportRow report, String? weather, String? generalNotes, String? submittedAtUtc, String? approvedAtUtc, String? lastRejectedAtUtc, String? lastRejectionReason, List<WorkInput> workItems, List<WorkerSelection> workers, List<MaterialInput> materials, List<IssueInput> issues, List<String> attachmentIds
});


@override $ReportRowCopyWith<$Res> get report;

}
/// @nodoc
class __$ReportDetailCopyWithImpl<$Res>
    implements _$ReportDetailCopyWith<$Res> {
  __$ReportDetailCopyWithImpl(this._self, this._then);

  final _ReportDetail _self;
  final $Res Function(_ReportDetail) _then;

/// Create a copy of ReportDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? report = null,Object? weather = freezed,Object? generalNotes = freezed,Object? submittedAtUtc = freezed,Object? approvedAtUtc = freezed,Object? lastRejectedAtUtc = freezed,Object? lastRejectionReason = freezed,Object? workItems = null,Object? workers = null,Object? materials = null,Object? issues = null,Object? attachmentIds = null,}) {
  return _then(_ReportDetail(
report: null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as ReportRow,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,generalNotes: freezed == generalNotes ? _self.generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as String?,submittedAtUtc: freezed == submittedAtUtc ? _self.submittedAtUtc : submittedAtUtc // ignore: cast_nullable_to_non_nullable
as String?,approvedAtUtc: freezed == approvedAtUtc ? _self.approvedAtUtc : approvedAtUtc // ignore: cast_nullable_to_non_nullable
as String?,lastRejectedAtUtc: freezed == lastRejectedAtUtc ? _self.lastRejectedAtUtc : lastRejectedAtUtc // ignore: cast_nullable_to_non_nullable
as String?,lastRejectionReason: freezed == lastRejectionReason ? _self.lastRejectionReason : lastRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,workItems: null == workItems ? _self._workItems : workItems // ignore: cast_nullable_to_non_nullable
as List<WorkInput>,workers: null == workers ? _self._workers : workers // ignore: cast_nullable_to_non_nullable
as List<WorkerSelection>,materials: null == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialInput>,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<IssueInput>,attachmentIds: null == attachmentIds ? _self._attachmentIds : attachmentIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of ReportDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportRowCopyWith<$Res> get report {
  
  return $ReportRowCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}


/// @nodoc
mixin _$AttachmentReceipt {

 String get attachmentId; String get revision;
/// Create a copy of AttachmentReceipt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttachmentReceiptCopyWith<AttachmentReceipt> get copyWith => _$AttachmentReceiptCopyWithImpl<AttachmentReceipt>(this as AttachmentReceipt, _$identity);

  /// Serializes this AttachmentReceipt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentReceipt&&(identical(other.attachmentId, attachmentId) || other.attachmentId == attachmentId)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attachmentId,revision);

@override
String toString() {
  return 'AttachmentReceipt(attachmentId: $attachmentId, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $AttachmentReceiptCopyWith<$Res>  {
  factory $AttachmentReceiptCopyWith(AttachmentReceipt value, $Res Function(AttachmentReceipt) _then) = _$AttachmentReceiptCopyWithImpl;
@useResult
$Res call({
 String attachmentId, String revision
});




}
/// @nodoc
class _$AttachmentReceiptCopyWithImpl<$Res>
    implements $AttachmentReceiptCopyWith<$Res> {
  _$AttachmentReceiptCopyWithImpl(this._self, this._then);

  final AttachmentReceipt _self;
  final $Res Function(AttachmentReceipt) _then;

/// Create a copy of AttachmentReceipt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attachmentId = null,Object? revision = null,}) {
  return _then(_self.copyWith(
attachmentId: null == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AttachmentReceipt].
extension AttachmentReceiptPatterns on AttachmentReceipt {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttachmentReceipt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttachmentReceipt() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttachmentReceipt value)  $default,){
final _that = this;
switch (_that) {
case _AttachmentReceipt():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttachmentReceipt value)?  $default,){
final _that = this;
switch (_that) {
case _AttachmentReceipt() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attachmentId,  String revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttachmentReceipt() when $default != null:
return $default(_that.attachmentId,_that.revision);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attachmentId,  String revision)  $default,) {final _that = this;
switch (_that) {
case _AttachmentReceipt():
return $default(_that.attachmentId,_that.revision);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attachmentId,  String revision)?  $default,) {final _that = this;
switch (_that) {
case _AttachmentReceipt() when $default != null:
return $default(_that.attachmentId,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttachmentReceipt implements AttachmentReceipt {
  const _AttachmentReceipt({required this.attachmentId, required this.revision});
  factory _AttachmentReceipt.fromJson(Map<String, dynamic> json) => _$AttachmentReceiptFromJson(json);

@override final  String attachmentId;
@override final  String revision;

/// Create a copy of AttachmentReceipt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttachmentReceiptCopyWith<_AttachmentReceipt> get copyWith => __$AttachmentReceiptCopyWithImpl<_AttachmentReceipt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttachmentReceiptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttachmentReceipt&&(identical(other.attachmentId, attachmentId) || other.attachmentId == attachmentId)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attachmentId,revision);

@override
String toString() {
  return 'AttachmentReceipt(attachmentId: $attachmentId, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$AttachmentReceiptCopyWith<$Res> implements $AttachmentReceiptCopyWith<$Res> {
  factory _$AttachmentReceiptCopyWith(_AttachmentReceipt value, $Res Function(_AttachmentReceipt) _then) = __$AttachmentReceiptCopyWithImpl;
@override @useResult
$Res call({
 String attachmentId, String revision
});




}
/// @nodoc
class __$AttachmentReceiptCopyWithImpl<$Res>
    implements _$AttachmentReceiptCopyWith<$Res> {
  __$AttachmentReceiptCopyWithImpl(this._self, this._then);

  final _AttachmentReceipt _self;
  final $Res Function(_AttachmentReceipt) _then;

/// Create a copy of AttachmentReceipt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attachmentId = null,Object? revision = null,}) {
  return _then(_AttachmentReceipt(
attachmentId: null == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AiSuggestion {

 int? get manpowerCount; String? get weather; String? get generalNotes; List<WorkInput> get workItems; List<MaterialInput> get materials; List<IssueInput> get issues; List<AiWorker> get workers; List<String> get lowConfidenceFields;
/// Create a copy of AiSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiSuggestionCopyWith<AiSuggestion> get copyWith => _$AiSuggestionCopyWithImpl<AiSuggestion>(this as AiSuggestion, _$identity);

  /// Serializes this AiSuggestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiSuggestion&&(identical(other.manpowerCount, manpowerCount) || other.manpowerCount == manpowerCount)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.generalNotes, generalNotes) || other.generalNotes == generalNotes)&&const DeepCollectionEquality().equals(other.workItems, workItems)&&const DeepCollectionEquality().equals(other.materials, materials)&&const DeepCollectionEquality().equals(other.issues, issues)&&const DeepCollectionEquality().equals(other.workers, workers)&&const DeepCollectionEquality().equals(other.lowConfidenceFields, lowConfidenceFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,manpowerCount,weather,generalNotes,const DeepCollectionEquality().hash(workItems),const DeepCollectionEquality().hash(materials),const DeepCollectionEquality().hash(issues),const DeepCollectionEquality().hash(workers),const DeepCollectionEquality().hash(lowConfidenceFields));

@override
String toString() {
  return 'AiSuggestion(manpowerCount: $manpowerCount, weather: $weather, generalNotes: $generalNotes, workItems: $workItems, materials: $materials, issues: $issues, workers: $workers, lowConfidenceFields: $lowConfidenceFields)';
}


}

/// @nodoc
abstract mixin class $AiSuggestionCopyWith<$Res>  {
  factory $AiSuggestionCopyWith(AiSuggestion value, $Res Function(AiSuggestion) _then) = _$AiSuggestionCopyWithImpl;
@useResult
$Res call({
 int? manpowerCount, String? weather, String? generalNotes, List<WorkInput> workItems, List<MaterialInput> materials, List<IssueInput> issues, List<AiWorker> workers, List<String> lowConfidenceFields
});




}
/// @nodoc
class _$AiSuggestionCopyWithImpl<$Res>
    implements $AiSuggestionCopyWith<$Res> {
  _$AiSuggestionCopyWithImpl(this._self, this._then);

  final AiSuggestion _self;
  final $Res Function(AiSuggestion) _then;

/// Create a copy of AiSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? manpowerCount = freezed,Object? weather = freezed,Object? generalNotes = freezed,Object? workItems = null,Object? materials = null,Object? issues = null,Object? workers = null,Object? lowConfidenceFields = null,}) {
  return _then(_self.copyWith(
manpowerCount: freezed == manpowerCount ? _self.manpowerCount : manpowerCount // ignore: cast_nullable_to_non_nullable
as int?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,generalNotes: freezed == generalNotes ? _self.generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as String?,workItems: null == workItems ? _self.workItems : workItems // ignore: cast_nullable_to_non_nullable
as List<WorkInput>,materials: null == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialInput>,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<IssueInput>,workers: null == workers ? _self.workers : workers // ignore: cast_nullable_to_non_nullable
as List<AiWorker>,lowConfidenceFields: null == lowConfidenceFields ? _self.lowConfidenceFields : lowConfidenceFields // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AiSuggestion].
extension AiSuggestionPatterns on AiSuggestion {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiSuggestion() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _AiSuggestion():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _AiSuggestion() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? manpowerCount,  String? weather,  String? generalNotes,  List<WorkInput> workItems,  List<MaterialInput> materials,  List<IssueInput> issues,  List<AiWorker> workers,  List<String> lowConfidenceFields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiSuggestion() when $default != null:
return $default(_that.manpowerCount,_that.weather,_that.generalNotes,_that.workItems,_that.materials,_that.issues,_that.workers,_that.lowConfidenceFields);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? manpowerCount,  String? weather,  String? generalNotes,  List<WorkInput> workItems,  List<MaterialInput> materials,  List<IssueInput> issues,  List<AiWorker> workers,  List<String> lowConfidenceFields)  $default,) {final _that = this;
switch (_that) {
case _AiSuggestion():
return $default(_that.manpowerCount,_that.weather,_that.generalNotes,_that.workItems,_that.materials,_that.issues,_that.workers,_that.lowConfidenceFields);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? manpowerCount,  String? weather,  String? generalNotes,  List<WorkInput> workItems,  List<MaterialInput> materials,  List<IssueInput> issues,  List<AiWorker> workers,  List<String> lowConfidenceFields)?  $default,) {final _that = this;
switch (_that) {
case _AiSuggestion() when $default != null:
return $default(_that.manpowerCount,_that.weather,_that.generalNotes,_that.workItems,_that.materials,_that.issues,_that.workers,_that.lowConfidenceFields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiSuggestion extends AiSuggestion {
  const _AiSuggestion({this.manpowerCount, this.weather, this.generalNotes, final  List<WorkInput> workItems = const [], final  List<MaterialInput> materials = const [], final  List<IssueInput> issues = const [], final  List<AiWorker> workers = const [], final  List<String> lowConfidenceFields = const []}): _workItems = workItems,_materials = materials,_issues = issues,_workers = workers,_lowConfidenceFields = lowConfidenceFields,super._();
  factory _AiSuggestion.fromJson(Map<String, dynamic> json) => _$AiSuggestionFromJson(json);

@override final  int? manpowerCount;
@override final  String? weather;
@override final  String? generalNotes;
 final  List<WorkInput> _workItems;
@override@JsonKey() List<WorkInput> get workItems {
  if (_workItems is EqualUnmodifiableListView) return _workItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workItems);
}

 final  List<MaterialInput> _materials;
@override@JsonKey() List<MaterialInput> get materials {
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_materials);
}

 final  List<IssueInput> _issues;
@override@JsonKey() List<IssueInput> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

 final  List<AiWorker> _workers;
@override@JsonKey() List<AiWorker> get workers {
  if (_workers is EqualUnmodifiableListView) return _workers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workers);
}

 final  List<String> _lowConfidenceFields;
@override@JsonKey() List<String> get lowConfidenceFields {
  if (_lowConfidenceFields is EqualUnmodifiableListView) return _lowConfidenceFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lowConfidenceFields);
}


/// Create a copy of AiSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiSuggestionCopyWith<_AiSuggestion> get copyWith => __$AiSuggestionCopyWithImpl<_AiSuggestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiSuggestionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiSuggestion&&(identical(other.manpowerCount, manpowerCount) || other.manpowerCount == manpowerCount)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.generalNotes, generalNotes) || other.generalNotes == generalNotes)&&const DeepCollectionEquality().equals(other._workItems, _workItems)&&const DeepCollectionEquality().equals(other._materials, _materials)&&const DeepCollectionEquality().equals(other._issues, _issues)&&const DeepCollectionEquality().equals(other._workers, _workers)&&const DeepCollectionEquality().equals(other._lowConfidenceFields, _lowConfidenceFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,manpowerCount,weather,generalNotes,const DeepCollectionEquality().hash(_workItems),const DeepCollectionEquality().hash(_materials),const DeepCollectionEquality().hash(_issues),const DeepCollectionEquality().hash(_workers),const DeepCollectionEquality().hash(_lowConfidenceFields));

@override
String toString() {
  return 'AiSuggestion(manpowerCount: $manpowerCount, weather: $weather, generalNotes: $generalNotes, workItems: $workItems, materials: $materials, issues: $issues, workers: $workers, lowConfidenceFields: $lowConfidenceFields)';
}


}

/// @nodoc
abstract mixin class _$AiSuggestionCopyWith<$Res> implements $AiSuggestionCopyWith<$Res> {
  factory _$AiSuggestionCopyWith(_AiSuggestion value, $Res Function(_AiSuggestion) _then) = __$AiSuggestionCopyWithImpl;
@override @useResult
$Res call({
 int? manpowerCount, String? weather, String? generalNotes, List<WorkInput> workItems, List<MaterialInput> materials, List<IssueInput> issues, List<AiWorker> workers, List<String> lowConfidenceFields
});




}
/// @nodoc
class __$AiSuggestionCopyWithImpl<$Res>
    implements _$AiSuggestionCopyWith<$Res> {
  __$AiSuggestionCopyWithImpl(this._self, this._then);

  final _AiSuggestion _self;
  final $Res Function(_AiSuggestion) _then;

/// Create a copy of AiSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? manpowerCount = freezed,Object? weather = freezed,Object? generalNotes = freezed,Object? workItems = null,Object? materials = null,Object? issues = null,Object? workers = null,Object? lowConfidenceFields = null,}) {
  return _then(_AiSuggestion(
manpowerCount: freezed == manpowerCount ? _self.manpowerCount : manpowerCount // ignore: cast_nullable_to_non_nullable
as int?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,generalNotes: freezed == generalNotes ? _self.generalNotes : generalNotes // ignore: cast_nullable_to_non_nullable
as String?,workItems: null == workItems ? _self._workItems : workItems // ignore: cast_nullable_to_non_nullable
as List<WorkInput>,materials: null == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialInput>,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<IssueInput>,workers: null == workers ? _self._workers : workers // ignore: cast_nullable_to_non_nullable
as List<AiWorker>,lowConfidenceFields: null == lowConfidenceFields ? _self._lowConfidenceFields : lowConfidenceFields // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AiWorker {

 String get name; String? get trade;
/// Create a copy of AiWorker
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiWorkerCopyWith<AiWorker> get copyWith => _$AiWorkerCopyWithImpl<AiWorker>(this as AiWorker, _$identity);

  /// Serializes this AiWorker to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiWorker&&(identical(other.name, name) || other.name == name)&&(identical(other.trade, trade) || other.trade == trade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,trade);

@override
String toString() {
  return 'AiWorker(name: $name, trade: $trade)';
}


}

/// @nodoc
abstract mixin class $AiWorkerCopyWith<$Res>  {
  factory $AiWorkerCopyWith(AiWorker value, $Res Function(AiWorker) _then) = _$AiWorkerCopyWithImpl;
@useResult
$Res call({
 String name, String? trade
});




}
/// @nodoc
class _$AiWorkerCopyWithImpl<$Res>
    implements $AiWorkerCopyWith<$Res> {
  _$AiWorkerCopyWithImpl(this._self, this._then);

  final AiWorker _self;
  final $Res Function(AiWorker) _then;

/// Create a copy of AiWorker
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? trade = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,trade: freezed == trade ? _self.trade : trade // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AiWorker].
extension AiWorkerPatterns on AiWorker {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiWorker value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiWorker() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiWorker value)  $default,){
final _that = this;
switch (_that) {
case _AiWorker():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiWorker value)?  $default,){
final _that = this;
switch (_that) {
case _AiWorker() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? trade)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiWorker() when $default != null:
return $default(_that.name,_that.trade);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? trade)  $default,) {final _that = this;
switch (_that) {
case _AiWorker():
return $default(_that.name,_that.trade);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? trade)?  $default,) {final _that = this;
switch (_that) {
case _AiWorker() when $default != null:
return $default(_that.name,_that.trade);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiWorker implements AiWorker {
  const _AiWorker({required this.name, this.trade});
  factory _AiWorker.fromJson(Map<String, dynamic> json) => _$AiWorkerFromJson(json);

@override final  String name;
@override final  String? trade;

/// Create a copy of AiWorker
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiWorkerCopyWith<_AiWorker> get copyWith => __$AiWorkerCopyWithImpl<_AiWorker>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiWorkerToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiWorker&&(identical(other.name, name) || other.name == name)&&(identical(other.trade, trade) || other.trade == trade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,trade);

@override
String toString() {
  return 'AiWorker(name: $name, trade: $trade)';
}


}

/// @nodoc
abstract mixin class _$AiWorkerCopyWith<$Res> implements $AiWorkerCopyWith<$Res> {
  factory _$AiWorkerCopyWith(_AiWorker value, $Res Function(_AiWorker) _then) = __$AiWorkerCopyWithImpl;
@override @useResult
$Res call({
 String name, String? trade
});




}
/// @nodoc
class __$AiWorkerCopyWithImpl<$Res>
    implements _$AiWorkerCopyWith<$Res> {
  __$AiWorkerCopyWithImpl(this._self, this._then);

  final _AiWorker _self;
  final $Res Function(_AiWorker) _then;

/// Create a copy of AiWorker
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? trade = freezed,}) {
  return _then(_AiWorker(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,trade: freezed == trade ? _self.trade : trade // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AiResult {

 AiSuggestion get draft; int get remainingTokens;
/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiResultCopyWith<AiResult> get copyWith => _$AiResultCopyWithImpl<AiResult>(this as AiResult, _$identity);

  /// Serializes this AiResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiResult&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.remainingTokens, remainingTokens) || other.remainingTokens == remainingTokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,draft,remainingTokens);

@override
String toString() {
  return 'AiResult(draft: $draft, remainingTokens: $remainingTokens)';
}


}

/// @nodoc
abstract mixin class $AiResultCopyWith<$Res>  {
  factory $AiResultCopyWith(AiResult value, $Res Function(AiResult) _then) = _$AiResultCopyWithImpl;
@useResult
$Res call({
 AiSuggestion draft, int remainingTokens
});


$AiSuggestionCopyWith<$Res> get draft;

}
/// @nodoc
class _$AiResultCopyWithImpl<$Res>
    implements $AiResultCopyWith<$Res> {
  _$AiResultCopyWithImpl(this._self, this._then);

  final AiResult _self;
  final $Res Function(AiResult) _then;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? remainingTokens = null,}) {
  return _then(_self.copyWith(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as AiSuggestion,remainingTokens: null == remainingTokens ? _self.remainingTokens : remainingTokens // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiSuggestionCopyWith<$Res> get draft {
  
  return $AiSuggestionCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [AiResult].
extension AiResultPatterns on AiResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiResult value)  $default,){
final _that = this;
switch (_that) {
case _AiResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiResult value)?  $default,){
final _that = this;
switch (_that) {
case _AiResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AiSuggestion draft,  int remainingTokens)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiResult() when $default != null:
return $default(_that.draft,_that.remainingTokens);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AiSuggestion draft,  int remainingTokens)  $default,) {final _that = this;
switch (_that) {
case _AiResult():
return $default(_that.draft,_that.remainingTokens);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AiSuggestion draft,  int remainingTokens)?  $default,) {final _that = this;
switch (_that) {
case _AiResult() when $default != null:
return $default(_that.draft,_that.remainingTokens);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiResult implements AiResult {
  const _AiResult({required this.draft, required this.remainingTokens});
  factory _AiResult.fromJson(Map<String, dynamic> json) => _$AiResultFromJson(json);

@override final  AiSuggestion draft;
@override final  int remainingTokens;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiResultCopyWith<_AiResult> get copyWith => __$AiResultCopyWithImpl<_AiResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiResult&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.remainingTokens, remainingTokens) || other.remainingTokens == remainingTokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,draft,remainingTokens);

@override
String toString() {
  return 'AiResult(draft: $draft, remainingTokens: $remainingTokens)';
}


}

/// @nodoc
abstract mixin class _$AiResultCopyWith<$Res> implements $AiResultCopyWith<$Res> {
  factory _$AiResultCopyWith(_AiResult value, $Res Function(_AiResult) _then) = __$AiResultCopyWithImpl;
@override @useResult
$Res call({
 AiSuggestion draft, int remainingTokens
});


@override $AiSuggestionCopyWith<$Res> get draft;

}
/// @nodoc
class __$AiResultCopyWithImpl<$Res>
    implements _$AiResultCopyWith<$Res> {
  __$AiResultCopyWithImpl(this._self, this._then);

  final _AiResult _self;
  final $Res Function(_AiResult) _then;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? remainingTokens = null,}) {
  return _then(_AiResult(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as AiSuggestion,remainingTokens: null == remainingTokens ? _self.remainingTokens : remainingTokens // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiSuggestionCopyWith<$Res> get draft {
  
  return $AiSuggestionCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

// dart format on
