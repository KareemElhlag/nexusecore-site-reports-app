import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/network/result.dart';
import 'models.dart';
part 'local_draft.freezed.dart';
part 'local_draft.g.dart';

enum SyncIntent { local, save, submit }

enum SyncStep { create, update, photo, submit }

@freezed
abstract class LocalDraft with _$LocalDraft {
  const LocalDraft._();
  const factory LocalDraft({
    required String scope,
    required String id,
    required DraftInput draft,
    String? projectId,
    String? projectName,
    String? engineerId,
    String? remoteId,
    String? revision,
    String? rejectionReason,
    @Default('') String transcript,
    @Default([]) List<String> reviewFields,
    @Default({}) Map<String, String> numberText,
    @Default(false) bool dirty,
    @Default(false) bool aiReviewed,
    @Default([]) List<String> uploadedAttachmentIds,
    @Default(SyncIntent.local) SyncIntent intent,
    SyncStep? inFlight,
    int? startedAt,
    // Omit empty new fields so existing serialized queue snapshots still match CAS.
    @JsonKey(includeIfNull: false) String? attemptKey,
    @JsonKey(includeIfNull: false) String? attemptPhotoId,
    @JsonKey(includeIfNull: false) int? retryNotBefore,
    @JsonKey(includeIfNull: false) bool? verifyRevision,
    FailureKind? blocked,
    @Default(false) bool delivered,
    required int updated,
  }) = _LocalDraft;
  factory LocalDraft.fromJson(Json json) => _$LocalDraftFromJson(json);
  bool get queued => intent != SyncIntent.local;
  bool get needsReview => reviewFields.isNotEmpty && !aiReviewed;
  bool get ready =>
      projectId != null && engineerId != null && draft.ready && !needsReview;
}
