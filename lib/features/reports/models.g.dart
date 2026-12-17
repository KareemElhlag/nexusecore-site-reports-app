// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NamedId _$NamedIdFromJson(Map<String, dynamic> json) =>
    _NamedId(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$NamedIdToJson(_NamedId instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_WorkInput _$WorkInputFromJson(Map<String, dynamic> json) => _WorkInput(
  title: json['title'] as String? ?? '',
  details: json['details'] as String?,
  order: (json['order'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$WorkInputToJson(_WorkInput instance) =>
    <String, dynamic>{
      'title': instance.title,
      'details': instance.details,
      'order': instance.order,
    };

_WorkerSelection _$WorkerSelectionFromJson(Map<String, dynamic> json) =>
    _WorkerSelection(
      source: workerSource(json['source']),
      id: json['id'] as String?,
      name: json['name'] as String?,
      trade: json['trade'] as String?,
    );

Map<String, dynamic> _$WorkerSelectionToJson(_WorkerSelection instance) =>
    <String, dynamic>{
      'source': writeWorkerSource(instance.source),
      'id': instance.id,
      'name': instance.name,
      'trade': instance.trade,
    };

_MaterialInput _$MaterialInputFromJson(Map<String, dynamic> json) =>
    _MaterialInput(
      name: json['name'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
    );

Map<String, dynamic> _$MaterialInputToJson(_MaterialInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'quantity': instance.quantity,
      'unit': instance.unit,
    };

_IssueInput _$IssueInputFromJson(Map<String, dynamic> json) => _IssueInput(
  title: json['title'] as String? ?? '',
  details: json['details'] as String?,
  severity: parseSeverity(json['severity']),
  status: json['status'] == null
      ? IssueStatus.open
      : issueStatus(json['status']),
);

Map<String, dynamic> _$IssueInputToJson(_IssueInput instance) =>
    <String, dynamic>{
      'title': instance.title,
      'details': instance.details,
      'severity': writeSeverity(instance.severity),
      'status': writeIssueStatus(instance.status),
    };

_DraftInput _$DraftInputFromJson(Map<String, dynamic> json) => _DraftInput(
  reportDate: json['reportDate'] as String,
  manpowerCount: (json['manpowerCount'] as num?)?.toInt(),
  weather: json['weather'] as String?,
  generalNotes: json['generalNotes'] as String?,
  workItems:
      (json['workItems'] as List<dynamic>?)
          ?.map((e) => WorkInput.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  workers:
      (json['workers'] as List<dynamic>?)
          ?.map((e) => WorkerSelection.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  materials:
      (json['materials'] as List<dynamic>?)
          ?.map((e) => MaterialInput.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  issues:
      (json['issues'] as List<dynamic>?)
          ?.map((e) => IssueInput.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$DraftInputToJson(_DraftInput instance) =>
    <String, dynamic>{
      'reportDate': instance.reportDate,
      'manpowerCount': instance.manpowerCount,
      'weather': instance.weather,
      'generalNotes': instance.generalNotes,
      'workItems': instance.workItems.map((e) => e.toJson()).toList(),
      'workers': instance.workers.map((e) => e.toJson()).toList(),
      'materials': instance.materials.map((e) => e.toJson()).toList(),
      'issues': instance.issues.map((e) => e.toJson()).toList(),
    };

_ReportRow _$ReportRowFromJson(Map<String, dynamic> json) => _ReportRow(
  id: json['id'] as String,
  projectId: json['projectId'] as String,
  projectName: json['projectName'] as String,
  engineerId: json['engineerId'] as String,
  subcontractorId: json['subcontractorId'] as String?,
  reportDate: json['reportDate'] as String,
  status: reportStatus(json['status']),
  manpowerCount: (json['manpowerCount'] as num).toInt(),
  revision: json['revision'] as String,
);

Map<String, dynamic> _$ReportRowToJson(_ReportRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectId': instance.projectId,
      'projectName': instance.projectName,
      'engineerId': instance.engineerId,
      'subcontractorId': instance.subcontractorId,
      'reportDate': instance.reportDate,
      'status': writeReportStatus(instance.status),
      'manpowerCount': instance.manpowerCount,
      'revision': instance.revision,
    };

_ReportDetail _$ReportDetailFromJson(Map<String, dynamic> json) =>
    _ReportDetail(
      report: ReportRow.fromJson(json['report'] as Map<String, dynamic>),
      weather: json['weather'] as String?,
      generalNotes: json['generalNotes'] as String?,
      submittedAtUtc: json['submittedAtUtc'] as String?,
      approvedAtUtc: json['approvedAtUtc'] as String?,
      lastRejectedAtUtc: json['lastRejectedAtUtc'] as String?,
      lastRejectionReason: json['lastRejectionReason'] as String?,
      workItems: (json['workItems'] as List<dynamic>)
          .map((e) => WorkInput.fromJson(e as Map<String, dynamic>))
          .toList(),
      workers: (json['workers'] as List<dynamic>)
          .map((e) => WorkerSelection.fromJson(e as Map<String, dynamic>))
          .toList(),
      materials: (json['materials'] as List<dynamic>)
          .map((e) => MaterialInput.fromJson(e as Map<String, dynamic>))
          .toList(),
      issues: (json['issues'] as List<dynamic>)
          .map((e) => IssueInput.fromJson(e as Map<String, dynamic>))
          .toList(),
      attachmentIds: (json['attachmentIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ReportDetailToJson(_ReportDetail instance) =>
    <String, dynamic>{
      'report': instance.report.toJson(),
      'weather': instance.weather,
      'generalNotes': instance.generalNotes,
      'submittedAtUtc': instance.submittedAtUtc,
      'approvedAtUtc': instance.approvedAtUtc,
      'lastRejectedAtUtc': instance.lastRejectedAtUtc,
      'lastRejectionReason': instance.lastRejectionReason,
      'workItems': instance.workItems.map((e) => e.toJson()).toList(),
      'workers': instance.workers.map((e) => e.toJson()).toList(),
      'materials': instance.materials.map((e) => e.toJson()).toList(),
      'issues': instance.issues.map((e) => e.toJson()).toList(),
      'attachmentIds': instance.attachmentIds,
    };

_AttachmentReceipt _$AttachmentReceiptFromJson(Map<String, dynamic> json) =>
    _AttachmentReceipt(
      attachmentId: json['attachmentId'] as String,
      revision: json['revision'] as String,
    );

Map<String, dynamic> _$AttachmentReceiptToJson(_AttachmentReceipt instance) =>
    <String, dynamic>{
      'attachmentId': instance.attachmentId,
      'revision': instance.revision,
    };

_AiSuggestion _$AiSuggestionFromJson(Map<String, dynamic> json) =>
    _AiSuggestion(
      manpowerCount: (json['manpowerCount'] as num?)?.toInt(),
      weather: json['weather'] as String?,
      generalNotes: json['generalNotes'] as String?,
      workItems:
          (json['workItems'] as List<dynamic>?)
              ?.map((e) => WorkInput.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      materials:
          (json['materials'] as List<dynamic>?)
              ?.map((e) => MaterialInput.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      issues:
          (json['issues'] as List<dynamic>?)
              ?.map((e) => IssueInput.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workers:
          (json['workers'] as List<dynamic>?)
              ?.map((e) => AiWorker.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      lowConfidenceFields:
          (json['lowConfidenceFields'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AiSuggestionToJson(_AiSuggestion instance) =>
    <String, dynamic>{
      'manpowerCount': instance.manpowerCount,
      'weather': instance.weather,
      'generalNotes': instance.generalNotes,
      'workItems': instance.workItems.map((e) => e.toJson()).toList(),
      'materials': instance.materials.map((e) => e.toJson()).toList(),
      'issues': instance.issues.map((e) => e.toJson()).toList(),
      'workers': instance.workers.map((e) => e.toJson()).toList(),
      'lowConfidenceFields': instance.lowConfidenceFields,
    };

_AiWorker _$AiWorkerFromJson(Map<String, dynamic> json) =>
    _AiWorker(name: json['name'] as String, trade: json['trade'] as String?);

Map<String, dynamic> _$AiWorkerToJson(_AiWorker instance) => <String, dynamic>{
  'name': instance.name,
  'trade': instance.trade,
};

_AiResult _$AiResultFromJson(Map<String, dynamic> json) => _AiResult(
  draft: AiSuggestion.fromJson(json['draft'] as Map<String, dynamic>),
  remainingTokens: (json['remainingTokens'] as num).toInt(),
);

Map<String, dynamic> _$AiResultToJson(_AiResult instance) => <String, dynamic>{
  'draft': instance.draft.toJson(),
  'remainingTokens': instance.remainingTokens,
};
