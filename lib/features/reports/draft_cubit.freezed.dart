// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DraftState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DraftState()';
}


}

/// @nodoc
class $DraftStateCopyWith<$Res>  {
$DraftStateCopyWith(DraftState _, $Res Function(DraftState) __);
}


/// Adds pattern-matching-related methods to [DraftState].
extension DraftStatePatterns on DraftState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DraftInitial value)?  initial,TResult Function( DraftLoading value)?  loading,TResult Function( DraftLoaded value)?  loaded,TResult Function( DraftError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DraftInitial() when initial != null:
return initial(_that);case DraftLoading() when loading != null:
return loading(_that);case DraftLoaded() when loaded != null:
return loaded(_that);case DraftError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DraftInitial value)  initial,required TResult Function( DraftLoading value)  loading,required TResult Function( DraftLoaded value)  loaded,required TResult Function( DraftError value)  error,}){
final _that = this;
switch (_that) {
case DraftInitial():
return initial(_that);case DraftLoading():
return loading(_that);case DraftLoaded():
return loaded(_that);case DraftError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DraftInitial value)?  initial,TResult? Function( DraftLoading value)?  loading,TResult? Function( DraftLoaded value)?  loaded,TResult? Function( DraftError value)?  error,}){
final _that = this;
switch (_that) {
case DraftInitial() when initial != null:
return initial(_that);case DraftLoading() when loading != null:
return loading(_that);case DraftLoaded() when loaded != null:
return loaded(_that);case DraftError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( DraftView view)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DraftInitial() when initial != null:
return initial();case DraftLoading() when loading != null:
return loading();case DraftLoaded() when loaded != null:
return loaded(_that.view);case DraftError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( DraftView view)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case DraftInitial():
return initial();case DraftLoading():
return loading();case DraftLoaded():
return loaded(_that.view);case DraftError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( DraftView view)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case DraftInitial() when initial != null:
return initial();case DraftLoading() when loading != null:
return loading();case DraftLoaded() when loaded != null:
return loaded(_that.view);case DraftError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class DraftInitial implements DraftState {
  const DraftInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DraftState.initial()';
}


}




/// @nodoc


class DraftLoading implements DraftState {
  const DraftLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DraftState.loading()';
}


}




/// @nodoc


class DraftLoaded implements DraftState {
  const DraftLoaded(this.view);
  

 final  DraftView view;

/// Create a copy of DraftState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftLoadedCopyWith<DraftLoaded> get copyWith => _$DraftLoadedCopyWithImpl<DraftLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftLoaded&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode => Object.hash(runtimeType,view);

@override
String toString() {
  return 'DraftState.loaded(view: $view)';
}


}

/// @nodoc
abstract mixin class $DraftLoadedCopyWith<$Res> implements $DraftStateCopyWith<$Res> {
  factory $DraftLoadedCopyWith(DraftLoaded value, $Res Function(DraftLoaded) _then) = _$DraftLoadedCopyWithImpl;
@useResult
$Res call({
 DraftView view
});


$DraftViewCopyWith<$Res> get view;

}
/// @nodoc
class _$DraftLoadedCopyWithImpl<$Res>
    implements $DraftLoadedCopyWith<$Res> {
  _$DraftLoadedCopyWithImpl(this._self, this._then);

  final DraftLoaded _self;
  final $Res Function(DraftLoaded) _then;

/// Create a copy of DraftState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(DraftLoaded(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as DraftView,
  ));
}

/// Create a copy of DraftState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DraftViewCopyWith<$Res> get view {
  
  return $DraftViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}
}

/// @nodoc


class DraftError implements DraftState {
  const DraftError(this.failure);
  

 final  Failure failure;

/// Create a copy of DraftState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftErrorCopyWith<DraftError> get copyWith => _$DraftErrorCopyWithImpl<DraftError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'DraftState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $DraftErrorCopyWith<$Res> implements $DraftStateCopyWith<$Res> {
  factory $DraftErrorCopyWith(DraftError value, $Res Function(DraftError) _then) = _$DraftErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$DraftErrorCopyWithImpl<$Res>
    implements $DraftErrorCopyWith<$Res> {
  _$DraftErrorCopyWithImpl(this._self, this._then);

  final DraftError _self;
  final $Res Function(DraftError) _then;

/// Create a copy of DraftState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(DraftError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc
mixin _$DraftView {

 LocalDraft get local; List<NamedId> get projects; NamedId? get engineer; List<StoredPhoto> get photos; Failure? get lookupFailure; Failure? get error; bool get working; bool get storageError; int get formEpoch;
/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftViewCopyWith<DraftView> get copyWith => _$DraftViewCopyWithImpl<DraftView>(this as DraftView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftView&&(identical(other.local, local) || other.local == local)&&const DeepCollectionEquality().equals(other.projects, projects)&&(identical(other.engineer, engineer) || other.engineer == engineer)&&const DeepCollectionEquality().equals(other.photos, photos)&&(identical(other.lookupFailure, lookupFailure) || other.lookupFailure == lookupFailure)&&(identical(other.error, error) || other.error == error)&&(identical(other.working, working) || other.working == working)&&(identical(other.storageError, storageError) || other.storageError == storageError)&&(identical(other.formEpoch, formEpoch) || other.formEpoch == formEpoch));
}


@override
int get hashCode => Object.hash(runtimeType,local,const DeepCollectionEquality().hash(projects),engineer,const DeepCollectionEquality().hash(photos),lookupFailure,error,working,storageError,formEpoch);

@override
String toString() {
  return 'DraftView(local: $local, projects: $projects, engineer: $engineer, photos: $photos, lookupFailure: $lookupFailure, error: $error, working: $working, storageError: $storageError, formEpoch: $formEpoch)';
}


}

/// @nodoc
abstract mixin class $DraftViewCopyWith<$Res>  {
  factory $DraftViewCopyWith(DraftView value, $Res Function(DraftView) _then) = _$DraftViewCopyWithImpl;
@useResult
$Res call({
 LocalDraft local, List<NamedId> projects, NamedId? engineer, List<StoredPhoto> photos, Failure? lookupFailure, Failure? error, bool working, bool storageError, int formEpoch
});


$LocalDraftCopyWith<$Res> get local;$NamedIdCopyWith<$Res>? get engineer;

}
/// @nodoc
class _$DraftViewCopyWithImpl<$Res>
    implements $DraftViewCopyWith<$Res> {
  _$DraftViewCopyWithImpl(this._self, this._then);

  final DraftView _self;
  final $Res Function(DraftView) _then;

/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? local = null,Object? projects = null,Object? engineer = freezed,Object? photos = null,Object? lookupFailure = freezed,Object? error = freezed,Object? working = null,Object? storageError = null,Object? formEpoch = null,}) {
  return _then(_self.copyWith(
local: null == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as LocalDraft,projects: null == projects ? _self.projects : projects // ignore: cast_nullable_to_non_nullable
as List<NamedId>,engineer: freezed == engineer ? _self.engineer : engineer // ignore: cast_nullable_to_non_nullable
as NamedId?,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<StoredPhoto>,lookupFailure: freezed == lookupFailure ? _self.lookupFailure : lookupFailure // ignore: cast_nullable_to_non_nullable
as Failure?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as Failure?,working: null == working ? _self.working : working // ignore: cast_nullable_to_non_nullable
as bool,storageError: null == storageError ? _self.storageError : storageError // ignore: cast_nullable_to_non_nullable
as bool,formEpoch: null == formEpoch ? _self.formEpoch : formEpoch // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalDraftCopyWith<$Res> get local {
  
  return $LocalDraftCopyWith<$Res>(_self.local, (value) {
    return _then(_self.copyWith(local: value));
  });
}/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedIdCopyWith<$Res>? get engineer {
    if (_self.engineer == null) {
    return null;
  }

  return $NamedIdCopyWith<$Res>(_self.engineer!, (value) {
    return _then(_self.copyWith(engineer: value));
  });
}
}


/// Adds pattern-matching-related methods to [DraftView].
extension DraftViewPatterns on DraftView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DraftView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DraftView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DraftView value)  $default,){
final _that = this;
switch (_that) {
case _DraftView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DraftView value)?  $default,){
final _that = this;
switch (_that) {
case _DraftView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocalDraft local,  List<NamedId> projects,  NamedId? engineer,  List<StoredPhoto> photos,  Failure? lookupFailure,  Failure? error,  bool working,  bool storageError,  int formEpoch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DraftView() when $default != null:
return $default(_that.local,_that.projects,_that.engineer,_that.photos,_that.lookupFailure,_that.error,_that.working,_that.storageError,_that.formEpoch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocalDraft local,  List<NamedId> projects,  NamedId? engineer,  List<StoredPhoto> photos,  Failure? lookupFailure,  Failure? error,  bool working,  bool storageError,  int formEpoch)  $default,) {final _that = this;
switch (_that) {
case _DraftView():
return $default(_that.local,_that.projects,_that.engineer,_that.photos,_that.lookupFailure,_that.error,_that.working,_that.storageError,_that.formEpoch);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocalDraft local,  List<NamedId> projects,  NamedId? engineer,  List<StoredPhoto> photos,  Failure? lookupFailure,  Failure? error,  bool working,  bool storageError,  int formEpoch)?  $default,) {final _that = this;
switch (_that) {
case _DraftView() when $default != null:
return $default(_that.local,_that.projects,_that.engineer,_that.photos,_that.lookupFailure,_that.error,_that.working,_that.storageError,_that.formEpoch);case _:
  return null;

}
}

}

/// @nodoc


class _DraftView implements DraftView {
  const _DraftView({required this.local, final  List<NamedId> projects = const [], this.engineer, final  List<StoredPhoto> photos = const [], this.lookupFailure, this.error, this.working = false, this.storageError = false, this.formEpoch = 0}): _projects = projects,_photos = photos;
  

@override final  LocalDraft local;
 final  List<NamedId> _projects;
@override@JsonKey() List<NamedId> get projects {
  if (_projects is EqualUnmodifiableListView) return _projects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_projects);
}

@override final  NamedId? engineer;
 final  List<StoredPhoto> _photos;
@override@JsonKey() List<StoredPhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override final  Failure? lookupFailure;
@override final  Failure? error;
@override@JsonKey() final  bool working;
@override@JsonKey() final  bool storageError;
@override@JsonKey() final  int formEpoch;

/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DraftViewCopyWith<_DraftView> get copyWith => __$DraftViewCopyWithImpl<_DraftView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftView&&(identical(other.local, local) || other.local == local)&&const DeepCollectionEquality().equals(other._projects, _projects)&&(identical(other.engineer, engineer) || other.engineer == engineer)&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.lookupFailure, lookupFailure) || other.lookupFailure == lookupFailure)&&(identical(other.error, error) || other.error == error)&&(identical(other.working, working) || other.working == working)&&(identical(other.storageError, storageError) || other.storageError == storageError)&&(identical(other.formEpoch, formEpoch) || other.formEpoch == formEpoch));
}


@override
int get hashCode => Object.hash(runtimeType,local,const DeepCollectionEquality().hash(_projects),engineer,const DeepCollectionEquality().hash(_photos),lookupFailure,error,working,storageError,formEpoch);

@override
String toString() {
  return 'DraftView(local: $local, projects: $projects, engineer: $engineer, photos: $photos, lookupFailure: $lookupFailure, error: $error, working: $working, storageError: $storageError, formEpoch: $formEpoch)';
}


}

/// @nodoc
abstract mixin class _$DraftViewCopyWith<$Res> implements $DraftViewCopyWith<$Res> {
  factory _$DraftViewCopyWith(_DraftView value, $Res Function(_DraftView) _then) = __$DraftViewCopyWithImpl;
@override @useResult
$Res call({
 LocalDraft local, List<NamedId> projects, NamedId? engineer, List<StoredPhoto> photos, Failure? lookupFailure, Failure? error, bool working, bool storageError, int formEpoch
});


@override $LocalDraftCopyWith<$Res> get local;@override $NamedIdCopyWith<$Res>? get engineer;

}
/// @nodoc
class __$DraftViewCopyWithImpl<$Res>
    implements _$DraftViewCopyWith<$Res> {
  __$DraftViewCopyWithImpl(this._self, this._then);

  final _DraftView _self;
  final $Res Function(_DraftView) _then;

/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? local = null,Object? projects = null,Object? engineer = freezed,Object? photos = null,Object? lookupFailure = freezed,Object? error = freezed,Object? working = null,Object? storageError = null,Object? formEpoch = null,}) {
  return _then(_DraftView(
local: null == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as LocalDraft,projects: null == projects ? _self._projects : projects // ignore: cast_nullable_to_non_nullable
as List<NamedId>,engineer: freezed == engineer ? _self.engineer : engineer // ignore: cast_nullable_to_non_nullable
as NamedId?,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<StoredPhoto>,lookupFailure: freezed == lookupFailure ? _self.lookupFailure : lookupFailure // ignore: cast_nullable_to_non_nullable
as Failure?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as Failure?,working: null == working ? _self.working : working // ignore: cast_nullable_to_non_nullable
as bool,storageError: null == storageError ? _self.storageError : storageError // ignore: cast_nullable_to_non_nullable
as bool,formEpoch: null == formEpoch ? _self.formEpoch : formEpoch // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalDraftCopyWith<$Res> get local {
  
  return $LocalDraftCopyWith<$Res>(_self.local, (value) {
    return _then(_self.copyWith(local: value));
  });
}/// Create a copy of DraftView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedIdCopyWith<$Res>? get engineer {
    if (_self.engineer == null) {
    return null;
  }

  return $NamedIdCopyWith<$Res>(_self.engineer!, (value) {
    return _then(_self.copyWith(engineer: value));
  });
}
}

// dart format on
