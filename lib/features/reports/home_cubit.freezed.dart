// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState()';
}


}

/// @nodoc
class $HomeStateCopyWith<$Res>  {
$HomeStateCopyWith(HomeState _, $Res Function(HomeState) __);
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeInitial value)?  initial,TResult Function( HomeLoading value)?  loading,TResult Function( HomeLoaded value)?  loaded,TResult Function( HomeError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeInitial() when initial != null:
return initial(_that);case HomeLoading() when loading != null:
return loading(_that);case HomeLoaded() when loaded != null:
return loaded(_that);case HomeError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeInitial value)  initial,required TResult Function( HomeLoading value)  loading,required TResult Function( HomeLoaded value)  loaded,required TResult Function( HomeError value)  error,}){
final _that = this;
switch (_that) {
case HomeInitial():
return initial(_that);case HomeLoading():
return loading(_that);case HomeLoaded():
return loaded(_that);case HomeError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeInitial value)?  initial,TResult? Function( HomeLoading value)?  loading,TResult? Function( HomeLoaded value)?  loaded,TResult? Function( HomeError value)?  error,}){
final _that = this;
switch (_that) {
case HomeInitial() when initial != null:
return initial(_that);case HomeLoading() when loading != null:
return loading(_that);case HomeLoaded() when loaded != null:
return loaded(_that);case HomeError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( HomeView view)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeInitial() when initial != null:
return initial();case HomeLoading() when loading != null:
return loading();case HomeLoaded() when loaded != null:
return loaded(_that.view);case HomeError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( HomeView view)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case HomeInitial():
return initial();case HomeLoading():
return loading();case HomeLoaded():
return loaded(_that.view);case HomeError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( HomeView view)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case HomeInitial() when initial != null:
return initial();case HomeLoading() when loading != null:
return loading();case HomeLoaded() when loaded != null:
return loaded(_that.view);case HomeError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class HomeInitial implements HomeState {
  const HomeInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.initial()';
}


}




/// @nodoc


class HomeLoading implements HomeState {
  const HomeLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.loading()';
}


}




/// @nodoc


class HomeLoaded implements HomeState {
  const HomeLoaded(this.view);
  

 final  HomeView view;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeLoadedCopyWith<HomeLoaded> get copyWith => _$HomeLoadedCopyWithImpl<HomeLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeLoaded&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode => Object.hash(runtimeType,view);

@override
String toString() {
  return 'HomeState.loaded(view: $view)';
}


}

/// @nodoc
abstract mixin class $HomeLoadedCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory $HomeLoadedCopyWith(HomeLoaded value, $Res Function(HomeLoaded) _then) = _$HomeLoadedCopyWithImpl;
@useResult
$Res call({
 HomeView view
});


$HomeViewCopyWith<$Res> get view;

}
/// @nodoc
class _$HomeLoadedCopyWithImpl<$Res>
    implements $HomeLoadedCopyWith<$Res> {
  _$HomeLoadedCopyWithImpl(this._self, this._then);

  final HomeLoaded _self;
  final $Res Function(HomeLoaded) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(HomeLoaded(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as HomeView,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeViewCopyWith<$Res> get view {
  
  return $HomeViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}
}

/// @nodoc


class HomeError implements HomeState {
  const HomeError(this.failure);
  

 final  Failure failure;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeErrorCopyWith<HomeError> get copyWith => _$HomeErrorCopyWithImpl<HomeError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'HomeState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HomeErrorCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory $HomeErrorCopyWith(HomeError value, $Res Function(HomeError) _then) = _$HomeErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$HomeErrorCopyWithImpl<$Res>
    implements $HomeErrorCopyWith<$Res> {
  _$HomeErrorCopyWithImpl(this._self, this._then);

  final HomeError _self;
  final $Res Function(HomeError) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(HomeError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc
mixin _$HomeView {

 List<LocalDraft> get local; List<ReportRow> get reports; List<NamedId> get projects; NamedId? get engineer; ReportStatus? get status; String? get project; String? get from; String? get to; Failure? get failure; bool get storageError; bool get loading; bool get more;
/// Create a copy of HomeView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeViewCopyWith<HomeView> get copyWith => _$HomeViewCopyWithImpl<HomeView>(this as HomeView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeView&&const DeepCollectionEquality().equals(other.local, local)&&const DeepCollectionEquality().equals(other.reports, reports)&&const DeepCollectionEquality().equals(other.projects, projects)&&(identical(other.engineer, engineer) || other.engineer == engineer)&&(identical(other.status, status) || other.status == status)&&(identical(other.project, project) || other.project == project)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.storageError, storageError) || other.storageError == storageError)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.more, more) || other.more == more));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(local),const DeepCollectionEquality().hash(reports),const DeepCollectionEquality().hash(projects),engineer,status,project,from,to,failure,storageError,loading,more);

@override
String toString() {
  return 'HomeView(local: $local, reports: $reports, projects: $projects, engineer: $engineer, status: $status, project: $project, from: $from, to: $to, failure: $failure, storageError: $storageError, loading: $loading, more: $more)';
}


}

/// @nodoc
abstract mixin class $HomeViewCopyWith<$Res>  {
  factory $HomeViewCopyWith(HomeView value, $Res Function(HomeView) _then) = _$HomeViewCopyWithImpl;
@useResult
$Res call({
 List<LocalDraft> local, List<ReportRow> reports, List<NamedId> projects, NamedId? engineer, ReportStatus? status, String? project, String? from, String? to, Failure? failure, bool storageError, bool loading, bool more
});


$NamedIdCopyWith<$Res>? get engineer;

}
/// @nodoc
class _$HomeViewCopyWithImpl<$Res>
    implements $HomeViewCopyWith<$Res> {
  _$HomeViewCopyWithImpl(this._self, this._then);

  final HomeView _self;
  final $Res Function(HomeView) _then;

/// Create a copy of HomeView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? local = null,Object? reports = null,Object? projects = null,Object? engineer = freezed,Object? status = freezed,Object? project = freezed,Object? from = freezed,Object? to = freezed,Object? failure = freezed,Object? storageError = null,Object? loading = null,Object? more = null,}) {
  return _then(_self.copyWith(
local: null == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as List<LocalDraft>,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<ReportRow>,projects: null == projects ? _self.projects : projects // ignore: cast_nullable_to_non_nullable
as List<NamedId>,engineer: freezed == engineer ? _self.engineer : engineer // ignore: cast_nullable_to_non_nullable
as NamedId?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportStatus?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,storageError: null == storageError ? _self.storageError : storageError // ignore: cast_nullable_to_non_nullable
as bool,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,more: null == more ? _self.more : more // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HomeView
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


/// Adds pattern-matching-related methods to [HomeView].
extension HomeViewPatterns on HomeView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeView value)  $default,){
final _that = this;
switch (_that) {
case _HomeView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeView value)?  $default,){
final _that = this;
switch (_that) {
case _HomeView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LocalDraft> local,  List<ReportRow> reports,  List<NamedId> projects,  NamedId? engineer,  ReportStatus? status,  String? project,  String? from,  String? to,  Failure? failure,  bool storageError,  bool loading,  bool more)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeView() when $default != null:
return $default(_that.local,_that.reports,_that.projects,_that.engineer,_that.status,_that.project,_that.from,_that.to,_that.failure,_that.storageError,_that.loading,_that.more);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LocalDraft> local,  List<ReportRow> reports,  List<NamedId> projects,  NamedId? engineer,  ReportStatus? status,  String? project,  String? from,  String? to,  Failure? failure,  bool storageError,  bool loading,  bool more)  $default,) {final _that = this;
switch (_that) {
case _HomeView():
return $default(_that.local,_that.reports,_that.projects,_that.engineer,_that.status,_that.project,_that.from,_that.to,_that.failure,_that.storageError,_that.loading,_that.more);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LocalDraft> local,  List<ReportRow> reports,  List<NamedId> projects,  NamedId? engineer,  ReportStatus? status,  String? project,  String? from,  String? to,  Failure? failure,  bool storageError,  bool loading,  bool more)?  $default,) {final _that = this;
switch (_that) {
case _HomeView() when $default != null:
return $default(_that.local,_that.reports,_that.projects,_that.engineer,_that.status,_that.project,_that.from,_that.to,_that.failure,_that.storageError,_that.loading,_that.more);case _:
  return null;

}
}

}

/// @nodoc


class _HomeView implements HomeView {
  const _HomeView({final  List<LocalDraft> local = const [], final  List<ReportRow> reports = const [], final  List<NamedId> projects = const [], this.engineer, this.status, this.project, this.from, this.to, this.failure, this.storageError = false, this.loading = false, this.more = false}): _local = local,_reports = reports,_projects = projects;
  

 final  List<LocalDraft> _local;
@override@JsonKey() List<LocalDraft> get local {
  if (_local is EqualUnmodifiableListView) return _local;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_local);
}

 final  List<ReportRow> _reports;
@override@JsonKey() List<ReportRow> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

 final  List<NamedId> _projects;
@override@JsonKey() List<NamedId> get projects {
  if (_projects is EqualUnmodifiableListView) return _projects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_projects);
}

@override final  NamedId? engineer;
@override final  ReportStatus? status;
@override final  String? project;
@override final  String? from;
@override final  String? to;
@override final  Failure? failure;
@override@JsonKey() final  bool storageError;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool more;

/// Create a copy of HomeView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeViewCopyWith<_HomeView> get copyWith => __$HomeViewCopyWithImpl<_HomeView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeView&&const DeepCollectionEquality().equals(other._local, _local)&&const DeepCollectionEquality().equals(other._reports, _reports)&&const DeepCollectionEquality().equals(other._projects, _projects)&&(identical(other.engineer, engineer) || other.engineer == engineer)&&(identical(other.status, status) || other.status == status)&&(identical(other.project, project) || other.project == project)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.storageError, storageError) || other.storageError == storageError)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.more, more) || other.more == more));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_local),const DeepCollectionEquality().hash(_reports),const DeepCollectionEquality().hash(_projects),engineer,status,project,from,to,failure,storageError,loading,more);

@override
String toString() {
  return 'HomeView(local: $local, reports: $reports, projects: $projects, engineer: $engineer, status: $status, project: $project, from: $from, to: $to, failure: $failure, storageError: $storageError, loading: $loading, more: $more)';
}


}

/// @nodoc
abstract mixin class _$HomeViewCopyWith<$Res> implements $HomeViewCopyWith<$Res> {
  factory _$HomeViewCopyWith(_HomeView value, $Res Function(_HomeView) _then) = __$HomeViewCopyWithImpl;
@override @useResult
$Res call({
 List<LocalDraft> local, List<ReportRow> reports, List<NamedId> projects, NamedId? engineer, ReportStatus? status, String? project, String? from, String? to, Failure? failure, bool storageError, bool loading, bool more
});


@override $NamedIdCopyWith<$Res>? get engineer;

}
/// @nodoc
class __$HomeViewCopyWithImpl<$Res>
    implements _$HomeViewCopyWith<$Res> {
  __$HomeViewCopyWithImpl(this._self, this._then);

  final _HomeView _self;
  final $Res Function(_HomeView) _then;

/// Create a copy of HomeView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? local = null,Object? reports = null,Object? projects = null,Object? engineer = freezed,Object? status = freezed,Object? project = freezed,Object? from = freezed,Object? to = freezed,Object? failure = freezed,Object? storageError = null,Object? loading = null,Object? more = null,}) {
  return _then(_HomeView(
local: null == local ? _self._local : local // ignore: cast_nullable_to_non_nullable
as List<LocalDraft>,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<ReportRow>,projects: null == projects ? _self._projects : projects // ignore: cast_nullable_to_non_nullable
as List<NamedId>,engineer: freezed == engineer ? _self.engineer : engineer // ignore: cast_nullable_to_non_nullable
as NamedId?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportStatus?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,storageError: null == storageError ? _self.storageError : storageError // ignore: cast_nullable_to_non_nullable
as bool,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,more: null == more ? _self.more : more // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HomeView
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
