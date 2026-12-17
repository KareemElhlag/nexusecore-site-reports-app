// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocalDraft {

 String get scope; String get id; DraftInput get draft; String? get projectId; String? get projectName; String? get engineerId; String? get remoteId; String? get revision; String? get rejectionReason; String get transcript; List<String> get reviewFields; Map<String, String> get numberText; bool get dirty; bool get aiReviewed; List<String> get uploadedAttachmentIds; SyncIntent get intent; SyncStep? get inFlight; int? get startedAt;// Omit empty new fields so existing serialized queue snapshots still match CAS.
@JsonKey(includeIfNull: false) String? get attemptKey;@JsonKey(includeIfNull: false) String? get attemptPhotoId;@JsonKey(includeIfNull: false) int? get retryNotBefore;@JsonKey(includeIfNull: false) bool? get verifyRevision; FailureKind? get blocked; bool get delivered; int get updated;
/// Create a copy of LocalDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalDraftCopyWith<LocalDraft> get copyWith => _$LocalDraftCopyWithImpl<LocalDraft>(this as LocalDraft, _$identity);

  /// Serializes this LocalDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalDraft&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.id, id) || other.id == id)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.engineerId, engineerId) || other.engineerId == engineerId)&&(identical(other.remoteId, remoteId) || other.remoteId == remoteId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other.reviewFields, reviewFields)&&const DeepCollectionEquality().equals(other.numberText, numberText)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.aiReviewed, aiReviewed) || other.aiReviewed == aiReviewed)&&const DeepCollectionEquality().equals(other.uploadedAttachmentIds, uploadedAttachmentIds)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.inFlight, inFlight) || other.inFlight == inFlight)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.attemptKey, attemptKey) || other.attemptKey == attemptKey)&&(identical(other.attemptPhotoId, attemptPhotoId) || other.attemptPhotoId == attemptPhotoId)&&(identical(other.retryNotBefore, retryNotBefore) || other.retryNotBefore == retryNotBefore)&&(identical(other.verifyRevision, verifyRevision) || other.verifyRevision == verifyRevision)&&(identical(other.blocked, blocked) || other.blocked == blocked)&&(identical(other.delivered, delivered) || other.delivered == delivered)&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,scope,id,draft,projectId,projectName,engineerId,remoteId,revision,rejectionReason,transcript,const DeepCollectionEquality().hash(reviewFields),const DeepCollectionEquality().hash(numberText),dirty,aiReviewed,const DeepCollectionEquality().hash(uploadedAttachmentIds),intent,inFlight,startedAt,attemptKey,attemptPhotoId,retryNotBefore,verifyRevision,blocked,delivered,updated]);

@override
String toString() {
  return 'LocalDraft(scope: $scope, id: $id, draft: $draft, projectId: $projectId, projectName: $projectName, engineerId: $engineerId, remoteId: $remoteId, revision: $revision, rejectionReason: $rejectionReason, transcript: $transcript, reviewFields: $reviewFields, numberText: $numberText, dirty: $dirty, aiReviewed: $aiReviewed, uploadedAttachmentIds: $uploadedAttachmentIds, intent: $intent, inFlight: $inFlight, startedAt: $startedAt, attemptKey: $attemptKey, attemptPhotoId: $attemptPhotoId, retryNotBefore: $retryNotBefore, verifyRevision: $verifyRevision, blocked: $blocked, delivered: $delivered, updated: $updated)';
}


}

/// @nodoc
abstract mixin class $LocalDraftCopyWith<$Res>  {
  factory $LocalDraftCopyWith(LocalDraft value, $Res Function(LocalDraft) _then) = _$LocalDraftCopyWithImpl;
@useResult
$Res call({
 String scope, String id, DraftInput draft, String? projectId, String? projectName, String? engineerId, String? remoteId, String? revision, String? rejectionReason, String transcript, List<String> reviewFields, Map<String, String> numberText, bool dirty, bool aiReviewed, List<String> uploadedAttachmentIds, SyncIntent intent, SyncStep? inFlight, int? startedAt,@JsonKey(includeIfNull: false) String? attemptKey,@JsonKey(includeIfNull: false) String? attemptPhotoId,@JsonKey(includeIfNull: false) int? retryNotBefore,@JsonKey(includeIfNull: false) bool? verifyRevision, FailureKind? blocked, bool delivered, int updated
});


$DraftInputCopyWith<$Res> get draft;

}
/// @nodoc
class _$LocalDraftCopyWithImpl<$Res>
    implements $LocalDraftCopyWith<$Res> {
  _$LocalDraftCopyWithImpl(this._self, this._then);

  final LocalDraft _self;
  final $Res Function(LocalDraft) _then;

/// Create a copy of LocalDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scope = null,Object? id = null,Object? draft = null,Object? projectId = freezed,Object? projectName = freezed,Object? engineerId = freezed,Object? remoteId = freezed,Object? revision = freezed,Object? rejectionReason = freezed,Object? transcript = null,Object? reviewFields = null,Object? numberText = null,Object? dirty = null,Object? aiReviewed = null,Object? uploadedAttachmentIds = null,Object? intent = null,Object? inFlight = freezed,Object? startedAt = freezed,Object? attemptKey = freezed,Object? attemptPhotoId = freezed,Object? retryNotBefore = freezed,Object? verifyRevision = freezed,Object? blocked = freezed,Object? delivered = null,Object? updated = null,}) {
  return _then(_self.copyWith(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as DraftInput,projectId: freezed == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String?,projectName: freezed == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String?,engineerId: freezed == engineerId ? _self.engineerId : engineerId // ignore: cast_nullable_to_non_nullable
as String?,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,transcript: null == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String,reviewFields: null == reviewFields ? _self.reviewFields : reviewFields // ignore: cast_nullable_to_non_nullable
as List<String>,numberText: null == numberText ? _self.numberText : numberText // ignore: cast_nullable_to_non_nullable
as Map<String, String>,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,aiReviewed: null == aiReviewed ? _self.aiReviewed : aiReviewed // ignore: cast_nullable_to_non_nullable
as bool,uploadedAttachmentIds: null == uploadedAttachmentIds ? _self.uploadedAttachmentIds : uploadedAttachmentIds // ignore: cast_nullable_to_non_nullable
as List<String>,intent: null == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as SyncIntent,inFlight: freezed == inFlight ? _self.inFlight : inFlight // ignore: cast_nullable_to_non_nullable
as SyncStep?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as int?,attemptKey: freezed == attemptKey ? _self.attemptKey : attemptKey // ignore: cast_nullable_to_non_nullable
as String?,attemptPhotoId: freezed == attemptPhotoId ? _self.attemptPhotoId : attemptPhotoId // ignore: cast_nullable_to_non_nullable
as String?,retryNotBefore: freezed == retryNotBefore ? _self.retryNotBefore : retryNotBefore // ignore: cast_nullable_to_non_nullable
as int?,verifyRevision: freezed == verifyRevision ? _self.verifyRevision : verifyRevision // ignore: cast_nullable_to_non_nullable
as bool?,blocked: freezed == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as FailureKind?,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as bool,updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of LocalDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DraftInputCopyWith<$Res> get draft {
  
  return $DraftInputCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [LocalDraft].
extension LocalDraftPatterns on LocalDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalDraft value)  $default,){
final _that = this;
switch (_that) {
case _LocalDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalDraft value)?  $default,){
final _that = this;
switch (_that) {
case _LocalDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String scope,  String id,  DraftInput draft,  String? projectId,  String? projectName,  String? engineerId,  String? remoteId,  String? revision,  String? rejectionReason,  String transcript,  List<String> reviewFields,  Map<String, String> numberText,  bool dirty,  bool aiReviewed,  List<String> uploadedAttachmentIds,  SyncIntent intent,  SyncStep? inFlight,  int? startedAt, @JsonKey(includeIfNull: false)  String? attemptKey, @JsonKey(includeIfNull: false)  String? attemptPhotoId, @JsonKey(includeIfNull: false)  int? retryNotBefore, @JsonKey(includeIfNull: false)  bool? verifyRevision,  FailureKind? blocked,  bool delivered,  int updated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalDraft() when $default != null:
return $default(_that.scope,_that.id,_that.draft,_that.projectId,_that.projectName,_that.engineerId,_that.remoteId,_that.revision,_that.rejectionReason,_that.transcript,_that.reviewFields,_that.numberText,_that.dirty,_that.aiReviewed,_that.uploadedAttachmentIds,_that.intent,_that.inFlight,_that.startedAt,_that.attemptKey,_that.attemptPhotoId,_that.retryNotBefore,_that.verifyRevision,_that.blocked,_that.delivered,_that.updated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String scope,  String id,  DraftInput draft,  String? projectId,  String? projectName,  String? engineerId,  String? remoteId,  String? revision,  String? rejectionReason,  String transcript,  List<String> reviewFields,  Map<String, String> numberText,  bool dirty,  bool aiReviewed,  List<String> uploadedAttachmentIds,  SyncIntent intent,  SyncStep? inFlight,  int? startedAt, @JsonKey(includeIfNull: false)  String? attemptKey, @JsonKey(includeIfNull: false)  String? attemptPhotoId, @JsonKey(includeIfNull: false)  int? retryNotBefore, @JsonKey(includeIfNull: false)  bool? verifyRevision,  FailureKind? blocked,  bool delivered,  int updated)  $default,) {final _that = this;
switch (_that) {
case _LocalDraft():
return $default(_that.scope,_that.id,_that.draft,_that.projectId,_that.projectName,_that.engineerId,_that.remoteId,_that.revision,_that.rejectionReason,_that.transcript,_that.reviewFields,_that.numberText,_that.dirty,_that.aiReviewed,_that.uploadedAttachmentIds,_that.intent,_that.inFlight,_that.startedAt,_that.attemptKey,_that.attemptPhotoId,_that.retryNotBefore,_that.verifyRevision,_that.blocked,_that.delivered,_that.updated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String scope,  String id,  DraftInput draft,  String? projectId,  String? projectName,  String? engineerId,  String? remoteId,  String? revision,  String? rejectionReason,  String transcript,  List<String> reviewFields,  Map<String, String> numberText,  bool dirty,  bool aiReviewed,  List<String> uploadedAttachmentIds,  SyncIntent intent,  SyncStep? inFlight,  int? startedAt, @JsonKey(includeIfNull: false)  String? attemptKey, @JsonKey(includeIfNull: false)  String? attemptPhotoId, @JsonKey(includeIfNull: false)  int? retryNotBefore, @JsonKey(includeIfNull: false)  bool? verifyRevision,  FailureKind? blocked,  bool delivered,  int updated)?  $default,) {final _that = this;
switch (_that) {
case _LocalDraft() when $default != null:
return $default(_that.scope,_that.id,_that.draft,_that.projectId,_that.projectName,_that.engineerId,_that.remoteId,_that.revision,_that.rejectionReason,_that.transcript,_that.reviewFields,_that.numberText,_that.dirty,_that.aiReviewed,_that.uploadedAttachmentIds,_that.intent,_that.inFlight,_that.startedAt,_that.attemptKey,_that.attemptPhotoId,_that.retryNotBefore,_that.verifyRevision,_that.blocked,_that.delivered,_that.updated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocalDraft extends LocalDraft {
  const _LocalDraft({required this.scope, required this.id, required this.draft, this.projectId, this.projectName, this.engineerId, this.remoteId, this.revision, this.rejectionReason, this.transcript = '', final  List<String> reviewFields = const [], final  Map<String, String> numberText = const {}, this.dirty = false, this.aiReviewed = false, final  List<String> uploadedAttachmentIds = const [], this.intent = SyncIntent.local, this.inFlight, this.startedAt, @JsonKey(includeIfNull: false) this.attemptKey, @JsonKey(includeIfNull: false) this.attemptPhotoId, @JsonKey(includeIfNull: false) this.retryNotBefore, @JsonKey(includeIfNull: false) this.verifyRevision, this.blocked, this.delivered = false, required this.updated}): _reviewFields = reviewFields,_numberText = numberText,_uploadedAttachmentIds = uploadedAttachmentIds,super._();
  factory _LocalDraft.fromJson(Map<String, dynamic> json) => _$LocalDraftFromJson(json);

@override final  String scope;
@override final  String id;
@override final  DraftInput draft;
@override final  String? projectId;
@override final  String? projectName;
@override final  String? engineerId;
@override final  String? remoteId;
@override final  String? revision;
@override final  String? rejectionReason;
@override@JsonKey() final  String transcript;
 final  List<String> _reviewFields;
@override@JsonKey() List<String> get reviewFields {
  if (_reviewFields is EqualUnmodifiableListView) return _reviewFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reviewFields);
}

 final  Map<String, String> _numberText;
@override@JsonKey() Map<String, String> get numberText {
  if (_numberText is EqualUnmodifiableMapView) return _numberText;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_numberText);
}

@override@JsonKey() final  bool dirty;
@override@JsonKey() final  bool aiReviewed;
 final  List<String> _uploadedAttachmentIds;
@override@JsonKey() List<String> get uploadedAttachmentIds {
  if (_uploadedAttachmentIds is EqualUnmodifiableListView) return _uploadedAttachmentIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uploadedAttachmentIds);
}

@override@JsonKey() final  SyncIntent intent;
@override final  SyncStep? inFlight;
@override final  int? startedAt;
// Omit empty new fields so existing serialized queue snapshots still match CAS.
@override@JsonKey(includeIfNull: false) final  String? attemptKey;
@override@JsonKey(includeIfNull: false) final  String? attemptPhotoId;
@override@JsonKey(includeIfNull: false) final  int? retryNotBefore;
@override@JsonKey(includeIfNull: false) final  bool? verifyRevision;
@override final  FailureKind? blocked;
@override@JsonKey() final  bool delivered;
@override final  int updated;

/// Create a copy of LocalDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalDraftCopyWith<_LocalDraft> get copyWith => __$LocalDraftCopyWithImpl<_LocalDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocalDraftToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalDraft&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.id, id) || other.id == id)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.projectName, projectName) || other.projectName == projectName)&&(identical(other.engineerId, engineerId) || other.engineerId == engineerId)&&(identical(other.remoteId, remoteId) || other.remoteId == remoteId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other._reviewFields, _reviewFields)&&const DeepCollectionEquality().equals(other._numberText, _numberText)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.aiReviewed, aiReviewed) || other.aiReviewed == aiReviewed)&&const DeepCollectionEquality().equals(other._uploadedAttachmentIds, _uploadedAttachmentIds)&&(identical(other.intent, intent) || other.intent == intent)&&(identical(other.inFlight, inFlight) || other.inFlight == inFlight)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.attemptKey, attemptKey) || other.attemptKey == attemptKey)&&(identical(other.attemptPhotoId, attemptPhotoId) || other.attemptPhotoId == attemptPhotoId)&&(identical(other.retryNotBefore, retryNotBefore) || other.retryNotBefore == retryNotBefore)&&(identical(other.verifyRevision, verifyRevision) || other.verifyRevision == verifyRevision)&&(identical(other.blocked, blocked) || other.blocked == blocked)&&(identical(other.delivered, delivered) || other.delivered == delivered)&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,scope,id,draft,projectId,projectName,engineerId,remoteId,revision,rejectionReason,transcript,const DeepCollectionEquality().hash(_reviewFields),const DeepCollectionEquality().hash(_numberText),dirty,aiReviewed,const DeepCollectionEquality().hash(_uploadedAttachmentIds),intent,inFlight,startedAt,attemptKey,attemptPhotoId,retryNotBefore,verifyRevision,blocked,delivered,updated]);

@override
String toString() {
  return 'LocalDraft(scope: $scope, id: $id, draft: $draft, projectId: $projectId, projectName: $projectName, engineerId: $engineerId, remoteId: $remoteId, revision: $revision, rejectionReason: $rejectionReason, transcript: $transcript, reviewFields: $reviewFields, numberText: $numberText, dirty: $dirty, aiReviewed: $aiReviewed, uploadedAttachmentIds: $uploadedAttachmentIds, intent: $intent, inFlight: $inFlight, startedAt: $startedAt, attemptKey: $attemptKey, attemptPhotoId: $attemptPhotoId, retryNotBefore: $retryNotBefore, verifyRevision: $verifyRevision, blocked: $blocked, delivered: $delivered, updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$LocalDraftCopyWith<$Res> implements $LocalDraftCopyWith<$Res> {
  factory _$LocalDraftCopyWith(_LocalDraft value, $Res Function(_LocalDraft) _then) = __$LocalDraftCopyWithImpl;
@override @useResult
$Res call({
 String scope, String id, DraftInput draft, String? projectId, String? projectName, String? engineerId, String? remoteId, String? revision, String? rejectionReason, String transcript, List<String> reviewFields, Map<String, String> numberText, bool dirty, bool aiReviewed, List<String> uploadedAttachmentIds, SyncIntent intent, SyncStep? inFlight, int? startedAt,@JsonKey(includeIfNull: false) String? attemptKey,@JsonKey(includeIfNull: false) String? attemptPhotoId,@JsonKey(includeIfNull: false) int? retryNotBefore,@JsonKey(includeIfNull: false) bool? verifyRevision, FailureKind? blocked, bool delivered, int updated
});


@override $DraftInputCopyWith<$Res> get draft;

}
/// @nodoc
class __$LocalDraftCopyWithImpl<$Res>
    implements _$LocalDraftCopyWith<$Res> {
  __$LocalDraftCopyWithImpl(this._self, this._then);

  final _LocalDraft _self;
  final $Res Function(_LocalDraft) _then;

/// Create a copy of LocalDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? id = null,Object? draft = null,Object? projectId = freezed,Object? projectName = freezed,Object? engineerId = freezed,Object? remoteId = freezed,Object? revision = freezed,Object? rejectionReason = freezed,Object? transcript = null,Object? reviewFields = null,Object? numberText = null,Object? dirty = null,Object? aiReviewed = null,Object? uploadedAttachmentIds = null,Object? intent = null,Object? inFlight = freezed,Object? startedAt = freezed,Object? attemptKey = freezed,Object? attemptPhotoId = freezed,Object? retryNotBefore = freezed,Object? verifyRevision = freezed,Object? blocked = freezed,Object? delivered = null,Object? updated = null,}) {
  return _then(_LocalDraft(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as DraftInput,projectId: freezed == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String?,projectName: freezed == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String?,engineerId: freezed == engineerId ? _self.engineerId : engineerId // ignore: cast_nullable_to_non_nullable
as String?,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,transcript: null == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String,reviewFields: null == reviewFields ? _self._reviewFields : reviewFields // ignore: cast_nullable_to_non_nullable
as List<String>,numberText: null == numberText ? _self._numberText : numberText // ignore: cast_nullable_to_non_nullable
as Map<String, String>,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,aiReviewed: null == aiReviewed ? _self.aiReviewed : aiReviewed // ignore: cast_nullable_to_non_nullable
as bool,uploadedAttachmentIds: null == uploadedAttachmentIds ? _self._uploadedAttachmentIds : uploadedAttachmentIds // ignore: cast_nullable_to_non_nullable
as List<String>,intent: null == intent ? _self.intent : intent // ignore: cast_nullable_to_non_nullable
as SyncIntent,inFlight: freezed == inFlight ? _self.inFlight : inFlight // ignore: cast_nullable_to_non_nullable
as SyncStep?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as int?,attemptKey: freezed == attemptKey ? _self.attemptKey : attemptKey // ignore: cast_nullable_to_non_nullable
as String?,attemptPhotoId: freezed == attemptPhotoId ? _self.attemptPhotoId : attemptPhotoId // ignore: cast_nullable_to_non_nullable
as String?,retryNotBefore: freezed == retryNotBefore ? _self.retryNotBefore : retryNotBefore // ignore: cast_nullable_to_non_nullable
as int?,verifyRevision: freezed == verifyRevision ? _self.verifyRevision : verifyRevision // ignore: cast_nullable_to_non_nullable
as bool?,blocked: freezed == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as FailureKind?,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as bool,updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of LocalDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DraftInputCopyWith<$Res> get draft {
  
  return $DraftInputCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

// dart format on
