import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/network/result.dart';
part 'models.freezed.dart';
part 'models.g.dart';

enum ReportStatus { draft, submitted, approved }

enum WorkerSource { local, hrEmployee, manual }

enum Severity { low, medium, high, critical }

enum IssueStatus { open, resolved }

T _enum<T extends Enum>(List<T> values, Object? raw) {
  if (raw is int && raw >= 0 && raw < values.length) return values[raw];
  return values.firstWhere(
    (v) => v.name.toLowerCase() == raw.toString().toLowerCase(),
  );
}

ReportStatus reportStatus(Object? value) => _enum(ReportStatus.values, value);
WorkerSource workerSource(Object? value) => _enum(WorkerSource.values, value);
Severity? parseSeverity(Object? value) =>
    value == null ? null : _enum(Severity.values, value);
IssueStatus issueStatus(Object? value) =>
    value == null ? IssueStatus.open : _enum(IssueStatus.values, value);
String _wire(Enum value) =>
    '${value.name[0].toUpperCase()}${value.name.substring(1)}';
String writeReportStatus(ReportStatus value) => _wire(value);
String writeWorkerSource(WorkerSource value) => _wire(value);
String? writeSeverity(Severity? value) => value == null ? null : _wire(value);
String writeIssueStatus(IssueStatus value) => _wire(value);
String dateOnly(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
String? optionalText(String value) =>
    value.trim().isEmpty ? null : value.trim();
String asciiNumber(String value) => value
    .trim()
    .replaceAllMapped(RegExp('[٠-٩۰-۹]'), (m) {
      final code = m[0]!.codeUnitAt(0);
      return (code >= 0x6f0 ? code - 0x6f0 : code - 0x660).toString();
    })
    .replaceAll('٫', '.');

@freezed
abstract class NamedId with _$NamedId {
  const factory NamedId({required String id, required String name}) = _NamedId;
  factory NamedId.fromJson(Json json) => _$NamedIdFromJson(json);
}

@freezed
abstract class WorkInput with _$WorkInput {
  const factory WorkInput({
    @Default('') String title,
    String? details,
    @Default(0) int order,
  }) = _WorkInput;
  factory WorkInput.fromJson(Json json) => _$WorkInputFromJson(json);
}

@freezed
abstract class WorkerSelection with _$WorkerSelection {
  const factory WorkerSelection({
    @JsonKey(fromJson: workerSource, toJson: writeWorkerSource)
    required WorkerSource source,
    String? id,
    String? name,
    String? trade,
  }) = _WorkerSelection;
  factory WorkerSelection.fromJson(Json json) =>
      _$WorkerSelectionFromJson(json);
}

@freezed
abstract class MaterialInput with _$MaterialInput {
  const factory MaterialInput({
    @Default('') String name,
    double? quantity,
    String? unit,
  }) = _MaterialInput;
  factory MaterialInput.fromJson(Json json) => _$MaterialInputFromJson(json);
}

@freezed
abstract class IssueInput with _$IssueInput {
  const factory IssueInput({
    @Default('') String title,
    String? details,
    @JsonKey(fromJson: parseSeverity, toJson: writeSeverity) Severity? severity,
    @JsonKey(fromJson: issueStatus, toJson: writeIssueStatus)
    @Default(IssueStatus.open)
    IssueStatus status,
  }) = _IssueInput;
  factory IssueInput.fromJson(Json json) => _$IssueInputFromJson(json);
}

@freezed
abstract class DraftInput with _$DraftInput {
  const DraftInput._();
  const factory DraftInput({
    required String reportDate,
    int? manpowerCount,
    String? weather,
    String? generalNotes,
    @Default([]) List<WorkInput> workItems,
    @Default([]) List<WorkerSelection> workers,
    @Default([]) List<MaterialInput> materials,
    @Default([]) List<IssueInput> issues,
  }) = _DraftInput;
  factory DraftInput.fromJson(Json json) => _$DraftInputFromJson(json);

  bool get ready {
    final date = DateTime.tryParse(reportDate);
    final n = manpowerCount;
    return date != null &&
        dateOnly(date) == reportDate &&
        n != null &&
        n >= 0 &&
        n <= 2147483647 &&
        workItems.every((w) => w.title.trim().isNotEmpty) &&
        workers.every(
          (w) => w.source == WorkerSource.manual
              ? w.name?.trim().isNotEmpty == true &&
                    w.trade?.trim().isNotEmpty == true
              : w.id?.isNotEmpty == true,
        ) &&
        materials.every(
          (m) =>
              m.name.trim().isNotEmpty &&
              m.unit?.trim().isNotEmpty == true &&
              m.quantity != null &&
              m.quantity!.isFinite &&
              m.quantity! > 0 &&
              m.quantity! < 100000000000000 &&
              ((m.quantity! * 10000).roundToDouble() - m.quantity! * 10000)
                      .abs() <=
                  0.000001,
        ) &&
        issues.every((i) => i.title.trim().isNotEmpty && i.severity != null);
  }

  Json wireJson() => copyWith(
    workItems: [
      for (var i = 0; i < workItems.length; i++)
        workItems[i].copyWith(order: i),
    ],
  ).toJson();
}

@freezed
abstract class ReportRow with _$ReportRow {
  const factory ReportRow({
    required String id,
    required String projectId,
    required String projectName,
    required String engineerId,
    String? subcontractorId,
    required String reportDate,
    @JsonKey(fromJson: reportStatus, toJson: writeReportStatus)
    required ReportStatus status,
    required int manpowerCount,
    required String revision,
  }) = _ReportRow;
  factory ReportRow.fromJson(Json json) => _$ReportRowFromJson(json);
}

@freezed
abstract class ReportDetail with _$ReportDetail {
  const ReportDetail._();
  const factory ReportDetail({
    required ReportRow report,
    String? weather,
    String? generalNotes,
    String? submittedAtUtc,
    String? approvedAtUtc,
    String? lastRejectedAtUtc,
    String? lastRejectionReason,
    required List<WorkInput> workItems,
    required List<WorkerSelection> workers,
    required List<MaterialInput> materials,
    required List<IssueInput> issues,
    required List<String> attachmentIds,
  }) = _ReportDetail;
  factory ReportDetail.fromJson(Json json) => _$ReportDetailFromJson(json);
  DraftInput get draft => DraftInput(
    reportDate: report.reportDate,
    manpowerCount: report.manpowerCount,
    weather: weather,
    generalNotes: generalNotes,
    workItems: workItems,
    workers: workers,
    materials: materials,
    issues: issues,
  );
}

@freezed
abstract class AttachmentReceipt with _$AttachmentReceipt {
  const factory AttachmentReceipt({
    required String attachmentId,
    required String revision,
  }) = _AttachmentReceipt;
  factory AttachmentReceipt.fromJson(Json json) =>
      _$AttachmentReceiptFromJson(json);
}

@freezed
abstract class AiSuggestion with _$AiSuggestion {
  const AiSuggestion._();
  const factory AiSuggestion({
    int? manpowerCount,
    String? weather,
    String? generalNotes,
    @Default([]) List<WorkInput> workItems,
    @Default([]) List<MaterialInput> materials,
    @Default([]) List<IssueInput> issues,
    @Default([]) List<AiWorker> workers,
    @Default([]) List<String> lowConfidenceFields,
  }) = _AiSuggestion;
  factory AiSuggestion.fromJson(Json json) => _$AiSuggestionFromJson(json);
  DraftInput draftFor(String date) => DraftInput(
    reportDate: date,
    manpowerCount: manpowerCount,
    weather: weather,
    generalNotes: generalNotes,
    workItems: workItems,
    materials: materials,
    issues: issues,
    workers: workers
        .map(
          (w) => WorkerSelection(
            source: WorkerSource.manual,
            name: w.name,
            trade: w.trade,
          ),
        )
        .toList(),
  );
  Set<String> get reviewFields => {
    ...lowConfidenceFields,
    if (manpowerCount == null) '/manpowerCount',
    for (var i = 0; i < workers.length; i++) '/workers/$i',
    for (var i = 0; i < materials.length; i++) ...[
      if (materials[i].quantity == null) '/materials/$i/quantity',
      if (materials[i].unit == null) '/materials/$i/unit',
    ],
    for (var i = 0; i < issues.length; i++)
      if (issues[i].severity == null) '/issues/$i/severity',
  };
}

@freezed
abstract class AiWorker with _$AiWorker {
  const factory AiWorker({required String name, String? trade}) = _AiWorker;
  factory AiWorker.fromJson(Json json) => _$AiWorkerFromJson(json);
}

@freezed
abstract class AiResult with _$AiResult {
  const factory AiResult({
    required AiSuggestion draft,
    required int remainingTokens,
  }) = _AiResult;
  factory AiResult.fromJson(Json json) => _$AiResultFromJson(json);
}
