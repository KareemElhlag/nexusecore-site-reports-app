// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_draft.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocalDraft _$LocalDraftFromJson(Map<String, dynamic> json) => _LocalDraft(
  scope: json['scope'] as String,
  id: json['id'] as String,
  draft: DraftInput.fromJson(json['draft'] as Map<String, dynamic>),
  projectId: json['projectId'] as String?,
  projectName: json['projectName'] as String?,
  engineerId: json['engineerId'] as String?,
  remoteId: json['remoteId'] as String?,
  revision: json['revision'] as String?,
  rejectionReason: json['rejectionReason'] as String?,
  transcript: json['transcript'] as String? ?? '',
  reviewFields:
      (json['reviewFields'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  numberText:
      (json['numberText'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const {},
  dirty: json['dirty'] as bool? ?? false,
  aiReviewed: json['aiReviewed'] as bool? ?? false,
  uploadedAttachmentIds:
      (json['uploadedAttachmentIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  intent:
      $enumDecodeNullable(_$SyncIntentEnumMap, json['intent']) ??
      SyncIntent.local,
  inFlight: $enumDecodeNullable(_$SyncStepEnumMap, json['inFlight']),
  startedAt: (json['startedAt'] as num?)?.toInt(),
  attemptKey: json['attemptKey'] as String?,
  attemptPhotoId: json['attemptPhotoId'] as String?,
  retryNotBefore: (json['retryNotBefore'] as num?)?.toInt(),
  verifyRevision: json['verifyRevision'] as bool?,
  blocked: $enumDecodeNullable(_$FailureKindEnumMap, json['blocked']),
  delivered: json['delivered'] as bool? ?? false,
  updated: (json['updated'] as num).toInt(),
);

Map<String, dynamic> _$LocalDraftToJson(_LocalDraft instance) =>
    <String, dynamic>{
      'scope': instance.scope,
      'id': instance.id,
      'draft': instance.draft.toJson(),
      'projectId': instance.projectId,
      'projectName': instance.projectName,
      'engineerId': instance.engineerId,
      'remoteId': instance.remoteId,
      'revision': instance.revision,
      'rejectionReason': instance.rejectionReason,
      'transcript': instance.transcript,
      'reviewFields': instance.reviewFields,
      'numberText': instance.numberText,
      'dirty': instance.dirty,
      'aiReviewed': instance.aiReviewed,
      'uploadedAttachmentIds': instance.uploadedAttachmentIds,
      'intent': _$SyncIntentEnumMap[instance.intent]!,
      'inFlight': _$SyncStepEnumMap[instance.inFlight],
      'startedAt': instance.startedAt,
      'attemptKey': ?instance.attemptKey,
      'attemptPhotoId': ?instance.attemptPhotoId,
      'retryNotBefore': ?instance.retryNotBefore,
      'verifyRevision': ?instance.verifyRevision,
      'blocked': _$FailureKindEnumMap[instance.blocked],
      'delivered': instance.delivered,
      'updated': instance.updated,
    };

const _$SyncIntentEnumMap = {
  SyncIntent.local: 'local',
  SyncIntent.save: 'save',
  SyncIntent.submit: 'submit',
};

const _$SyncStepEnumMap = {
  SyncStep.create: 'create',
  SyncStep.update: 'update',
  SyncStep.photo: 'photo',
  SyncStep.submit: 'submit',
};

const _$FailureKindEnumMap = {
  FailureKind.offline: 'offline',
  FailureKind.uncertain: 'uncertain',
  FailureKind.auth: 'auth',
  FailureKind.forbidden: 'forbidden',
  FailureKind.missing: 'missing',
  FailureKind.conflict: 'conflict',
  FailureKind.idempotencyConflict: 'idempotencyConflict',
  FailureKind.invalid: 'invalid',
  FailureKind.credits: 'credits',
  FailureKind.service: 'service',
  FailureKind.storage: 'storage',
  FailureKind.demo: 'demo',
};
