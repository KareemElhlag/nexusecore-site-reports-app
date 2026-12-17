import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/network/result.dart';
import '../../core/shared/widgets.dart';
import 'draft_cubit.dart';
import 'home_page.dart';
import 'local_draft.dart';
import 'models.dart';
import 'reports_repository.dart';
import 'speech.dart';
import 'sync_queue.dart';
import 'worker_picker.dart';

class DraftPage extends StatefulWidget {
  const DraftPage({super.key, required this.repository});
  final ReportsRepository repository;
  @override
  State<DraftPage> createState() => _DraftPageState();
}

class _DraftPageState extends State<DraftPage> {
  final speech = LocalSpeech();
  final transcript = TextEditingController();
  bool listening = false;
  bool transcriptLoaded = false;
  late final StreamSubscription<QueueEvent> _synced;
  @override
  void initState() {
    super.initState();
    _synced = context.read<DraftCubit>().completions.listen((event) {
      if (mounted &&
          event.intent == SyncIntent.submit &&
          ModalRoute.of(context)?.isCurrent == true) {
        context.go('/');
      }
    });
  }

  @override
  void dispose() {
    unawaited(_synced.cancel());
    transcript.dispose();
    unawaited(speech.close());
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> dictate(DraftCubit cubit) async {
    if (listening) {
      await speech.stop();
      if (mounted) setState(() => listening = false);
      return;
    }
    final existing = transcript.text.trim();
    final l = context.l;
    setState(() => listening = true);
    void failed() {
      if (mounted && listening) {
        setState(() => listening = false);
        _message(l.speechUnavailable);
      }
    }

    try {
      if (!await speech.start(
        Localizations.localeOf(context).languageCode,
        text: (spoken) {
          if (!mounted) return;
          var combined = existing.isEmpty ? spoken : '$existing\n$spoken';
          if (combined.runes.length > 2000) {
            combined = String.fromCharCodes(combined.runes.take(2000));
          }
          transcript.value = TextEditingValue(
            text: combined,
            selection: TextSelection.collapsed(offset: combined.length),
          );
          cubit.edit((d) => d.copyWith(transcript: combined));
        },
        stopped: () {
          if (mounted) setState(() => listening = false);
        },
        failed: failed,
      )) {
        failed();
      }
    } catch (_) {
      failed();
    }
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<DraftCubit, DraftState>(
    builder: (context, state) {
      final cubit = context.read<DraftCubit>();
      final view = cubit.view;
      final l = context.l;
      if (!transcriptLoaded && view != null) {
        transcript.text = view.local.transcript;
        transcriptLoaded = true;
      }
      return PopScope(
        canPop: view?.storageError != true,
        child: Scaffold(
          appBar: AppBar(
            title: Text(l.draftTitle),
            actions: [
              if (view != null &&
                  !view.working &&
                  (!view.local.queued || view.local.blocked != null))
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l.discardLocal,
                  onPressed: () async {
                    if (!await confirmAction(
                      context,
                      l.discardLocal,
                      l.discardConfirm,
                      l.delete,
                    )) {
                      return;
                    }
                    if (context.mounted &&
                        await cubit.discardLocal() &&
                        context.mounted) {
                      context.go('/');
                    }
                  },
                ),
            ],
          ),
          bottomNavigationBar: view == null || view.local.queued
              ? null
              : SafeArea(
                  top: false,
                  child: Material(
                    color: context.colors.surface,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Center(
                        heightFactor: 1,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            AppButton(
                              l.saveDraft,
                              secondary: true,
                              icon: Icons.save_outlined,
                              onPressed: view.working || listening
                                  ? null
                                  : () async {
                                      FocusScope.of(context).unfocus();
                                      if (!view.local.ready) {
                                        if (await cubit.saveOnDevice() &&
                                            context.mounted) {
                                          _message(l.savedLocal);
                                        }
                                        return;
                                      }
                                      if (await cubit.queue(SyncIntent.save) &&
                                          context.mounted) {
                                        _message(l.queuedMessage);
                                        context.go('/');
                                      }
                                    },
                            ),
                            AppButton(
                              l.submit,
                              icon: Icons.send_outlined,
                              onPressed: view.working || listening
                                  ? null
                                  : () async {
                                      if (!view.local.ready) {
                                        _message(l.invalidDraft);
                                        return;
                                      }
                                      if (!await confirmAction(
                                            context,
                                            l.submit,
                                            l.submitConfirm,
                                            l.submit,
                                          ) ||
                                          !context.mounted) {
                                        return;
                                      }
                                      if (await cubit.queue(
                                            SyncIntent.submit,
                                          ) &&
                                          context.mounted) {
                                        _message(l.queuedMessage);
                                        context.go('/');
                                      }
                                    },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
          body: switch (state) {
            DraftInitial() || DraftLoading() => const AppLoading(),
            DraftError(:final failure) => PageColumn(
              children: [
                ErrorView(
                  failureLabel(context, failure.kind),
                  retry: cubit.load,
                ),
              ],
            ),
            DraftLoaded() => _body(context, cubit, view!),
          },
        ),
      );
    },
  );

  Widget _body(BuildContext context, DraftCubit cubit, DraftView view) {
    final l = context.l;
    final r = view.local;
    final d = r.draft;
    final enabled = !r.queued && !view.working;
    final projects = <String, String>{
      for (final value in view.projects) value.id: value.name,
      if (r.projectId != null && !view.projects.any((p) => p.id == r.projectId))
        r.projectId!: r.projectName ?? l.project,
    };
    return PageColumn(
      children: [
        if (view.storageError)
          ErrorView(l.storageError, retry: cubit.saveOnDevice),
        if (r.queued) ...[
          MessageBanner(
            r.intent == SyncIntent.submit ? l.queuedSubmit : l.queuedSave,
            icon: Icons.cloud_upload_outlined,
          ),
          Text(l.queueInfo),
          if (r.blocked case final reason?)
            ErrorView(
              reason == FailureKind.uncertain
                  ? l.uncertainWrite
                  : failureLabel(context, reason),
            ),
          if (r.blocked == null)
            AppButton(l.retrySync, secondary: true, onPressed: cubit.trySync),
          if (r.inFlight == null &&
              r.blocked != FailureKind.conflict &&
              !r.delivered)
            TextButton(onPressed: cubit.stopQueue, child: Text(l.cancelQueue)),
          if (r.remoteId != null)
            AppButton(
              l.openReport,
              secondary: true,
              onPressed: () => context.push('/report/${r.remoteId}'),
            ),
        ],
        if (r.rejectionReason case final reason?)
          MessageBanner('${l.returnedTitle}: $reason', warning: true),
        if (!r.queued && r.remoteId == null && r.engineerId == null)
          ErrorView(
            view.lookupFailure?.kind == FailureKind.missing
                ? l.notLinked
                : view.lookupFailure?.kind == FailureKind.forbidden
                ? l.forbiddenError
                : l.identityWait,
            retry: cubit.lookups,
          ),
        if (!r.queued && projects.isEmpty)
          ErrorView(l.noProjects, retry: cubit.lookups),
        if (view.error case final e?)
          ErrorView(
            e is DeviceFailure && e.kind == FailureKind.invalid
                ? l.photoInvalid
                : failureLabel(context, e.kind),
          ),
        if (view.working) const LinearProgressIndicator(),
        _Section(l.summaryTitle, Icons.event_note_outlined, [
          DropdownButtonFormField<String>(
            key: ValueKey('project-${r.projectId}'),
            initialValue: r.projectId,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.project),
            hint: Text(l.chooseProject),
            items: [
              for (final entry in projects.entries)
                DropdownMenuItem(
                  value: entry.key,
                  child: Text(entry.value, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: !enabled || r.remoteId != null
                ? null
                : (id) => cubit.edit(
                    (old) =>
                        old.copyWith(projectId: id, projectName: projects[id]),
                  ),
          ),
          if (view.engineer case final engineer?)
            Text('${l.engineer}: ${engineer.name}'),
          AppButton(
            '${l.reportDate}: ${d.reportDate}',
            icon: Icons.calendar_today_outlined,
            secondary: true,
            onPressed: !enabled
                ? null
                : () async {
                    final date = await chooseDate(context, d.reportDate);
                    if (date != null && context.mounted) {
                      cubit.input((old) => old.copyWith(reportDate: date));
                    }
                  },
          ),
          _field(
            context,
            view,
            '/manpowerCount',
            l.manpower,
            r.numberText['/manpowerCount'] ?? d.manpowerCount?.toString(),
            !enabled,
            (x) {
              final y = asciiNumber(x);
              cubit.edit(
                (old) => old.copyWith(
                  dirty: true,
                  numberText: {...old.numberText, '/manpowerCount': x},
                  draft: old.draft.copyWith(
                    manpowerCount: RegExp(r'^\d{1,10}$').hasMatch(y)
                        ? int.tryParse(y)
                        : null,
                  ),
                ),
              );
            },
            number: true,
            max: 10,
          ),
          _field(
            context,
            view,
            '/weather',
            l.weather,
            d.weather,
            !enabled,
            (x) => cubit.input((old) => old.copyWith(weather: optionalText(x))),
            max: 120,
          ),
          _field(
            context,
            view,
            '/generalNotes',
            l.notes,
            d.generalNotes,
            !enabled,
            (x) => cubit.input(
              (old) => old.copyWith(generalNotes: optionalText(x)),
            ),
            max: 4000,
            lines: 3,
          ),
        ]),
        _Section(l.transcriptTitle, Icons.mic_none, [
          Text(l.transcriptIntro),
          TextField(
            controller: transcript,
            readOnly: !enabled || listening,
            maxLength: 2000,
            minLines: 3,
            maxLines: 7,
            decoration: InputDecoration(
              labelText: l.transcript,
              alignLabelWithHint: true,
            ),
            onChanged: (x) => cubit.edit((o) => o.copyWith(transcript: x)),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (speech.supported)
                AppButton(
                  listening ? l.stopRecord : l.record,
                  icon: listening ? Icons.stop : Icons.mic_none,
                  secondary: true,
                  onPressed: enabled ? () => dictate(cubit) : null,
                ),
              AppButton(
                l.aiDraft,
                icon: Icons.auto_awesome_outlined,
                onPressed: !enabled || listening || r.transcript.trim().isEmpty
                    ? null
                    : () async {
                        if (await confirmAction(
                              context,
                              l.aiDraft,
                              l.aiConfirm,
                              l.confirm,
                            ) &&
                            context.mounted) {
                          await cubit.suggest();
                        }
                      },
              ),
            ],
          ),
        ]),
        if (r.reviewFields.isNotEmpty)
          _Section(l.aiReviewTitle, Icons.fact_check_outlined, [
            Text(l.reviewHint),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.reviewDone),
              value: r.aiReviewed,
              onChanged: !enabled
                  ? null
                  : (v) => cubit.edit(
                      (old) => old.copyWith(aiReviewed: v == true),
                    ),
            ),
          ]),
        _Section(l.workItems, Icons.construction, [
          for (var i = 0; i < d.workItems.length; i++)
            _row(context, i, enabled, () => _remove(cubit, 'workItems', i), [
              _field(
                context,
                view,
                '/workItems/$i/title',
                l.title,
                d.workItems[i].title,
                !enabled,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    workItems: _replace(
                      o.workItems,
                      i,
                      o.workItems[i].copyWith(title: x.trim()),
                    ),
                  ),
                ),
                max: 200,
              ),
              _field(
                context,
                view,
                '/workItems/$i/details',
                l.details,
                d.workItems[i].details,
                !enabled,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    workItems: _replace(
                      o.workItems,
                      i,
                      o.workItems[i].copyWith(details: optionalText(x)),
                    ),
                  ),
                ),
                max: 2000,
                lines: 2,
              ),
            ]),
          if (enabled && d.workItems.length < 100)
            AppButton(
              l.add,
              icon: Icons.add,
              secondary: true,
              onPressed: () => cubit.input(
                (o) =>
                    o.copyWith(workItems: [...o.workItems, const WorkInput()]),
              ),
            ),
        ]),
        _Section(l.workers, Icons.groups_outlined, [
          for (var i = 0; i < d.workers.length; i++)
            _row(context, i, enabled, () => _remove(cubit, 'workers', i), [
              Text(
                sourceLabel(context, d.workers[i].source),
                style: context.type.labelLarge,
              ),
              _field(
                context,
                view,
                '/workers/$i/name',
                l.workerName,
                d.workers[i].name,
                !enabled || d.workers[i].source != WorkerSource.manual,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    workers: _replace(
                      o.workers,
                      i,
                      o.workers[i].copyWith(name: optionalText(x)),
                    ),
                  ),
                ),
                max: 200,
              ),
              _field(
                context,
                view,
                '/workers/$i/trade',
                l.workerTrade,
                d.workers[i].trade,
                !enabled || d.workers[i].source != WorkerSource.manual,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    workers: _replace(
                      o.workers,
                      i,
                      o.workers[i].copyWith(trade: optionalText(x)),
                    ),
                  ),
                ),
                max: 120,
              ),
              if (enabled)
                TextButton.icon(
                  icon: const Icon(Icons.swap_horiz),
                  label: Text(l.workerSearch),
                  onPressed: () async {
                    final w = await pickWorker(
                      context,
                      widget.repository,
                      r.scope,
                    );
                    if (w != null && context.mounted) {
                      cubit.edit(
                        (old) => old.copyWith(
                          dirty: true,
                          draft: old.draft.copyWith(
                            workers: _replace(old.draft.workers, i, w),
                          ),
                        ),
                        resetForm: true,
                      );
                    }
                  },
                ),
            ]),
          if (enabled && d.workers.length < 50)
            AppButton(
              l.workerSearch,
              icon: Icons.person_add_alt,
              secondary: true,
              onPressed: () async {
                final w = await pickWorker(context, widget.repository, r.scope);
                if (w != null && context.mounted) {
                  cubit.input((o) => o.copyWith(workers: [...o.workers, w]));
                }
              },
            ),
        ]),
        _Section(l.materials, Icons.inventory_2_outlined, [
          for (var i = 0; i < d.materials.length; i++)
            _row(context, i, enabled, () => _remove(cubit, 'materials', i), [
              _field(
                context,
                view,
                '/materials/$i/name',
                l.materialName,
                d.materials[i].name,
                !enabled,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    materials: _replace(
                      o.materials,
                      i,
                      o.materials[i].copyWith(name: x.trim()),
                    ),
                  ),
                ),
                max: 200,
              ),
              _field(
                context,
                view,
                '/materials/$i/quantity',
                l.quantity,
                r.numberText['/materials/$i/quantity'] ??
                    d.materials[i].quantity?.toString(),
                !enabled,
                (x) {
                  final y = asciiNumber(x);
                  cubit.edit(
                    (old) => old.copyWith(
                      dirty: true,
                      numberText: {
                        ...old.numberText,
                        '/materials/$i/quantity': x,
                      },
                      draft: old.draft.copyWith(
                        materials: _replace(
                          old.draft.materials,
                          i,
                          old.draft.materials[i].copyWith(
                            quantity:
                                RegExp(r'^\d{1,14}(?:\.\d{1,4})?$').hasMatch(y)
                                ? double.tryParse(y)
                                : null,
                          ),
                        ),
                      ),
                    ),
                  );
                },
                number: true,
                max: 19,
              ),
              _field(
                context,
                view,
                '/materials/$i/unit',
                l.unit,
                d.materials[i].unit,
                !enabled,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    materials: _replace(
                      o.materials,
                      i,
                      o.materials[i].copyWith(unit: optionalText(x)),
                    ),
                  ),
                ),
                max: 32,
              ),
            ]),
          if (enabled && d.materials.length < 100)
            AppButton(
              l.add,
              icon: Icons.add,
              secondary: true,
              onPressed: () => cubit.input(
                (o) => o.copyWith(
                  materials: [...o.materials, const MaterialInput()],
                ),
              ),
            ),
        ]),
        _Section(l.issues, Icons.warning_amber_outlined, [
          for (var i = 0; i < d.issues.length; i++)
            _row(context, i, enabled, () => _remove(cubit, 'issues', i), [
              _field(
                context,
                view,
                '/issues/$i/title',
                l.title,
                d.issues[i].title,
                !enabled,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    issues: _replace(
                      o.issues,
                      i,
                      o.issues[i].copyWith(title: x.trim()),
                    ),
                  ),
                ),
                max: 200,
              ),
              _field(
                context,
                view,
                '/issues/$i/details',
                l.details,
                d.issues[i].details,
                !enabled,
                (x) => cubit.input(
                  (o) => o.copyWith(
                    issues: _replace(
                      o.issues,
                      i,
                      o.issues[i].copyWith(details: optionalText(x)),
                    ),
                  ),
                ),
                max: 2000,
                lines: 2,
              ),
              DropdownButtonFormField<Severity>(
                key: ValueKey('${view.formEpoch}-severity-$i'),
                initialValue: d.issues[i].severity,
                decoration: _decoration(
                  context,
                  l.severity,
                  _marked(r, '/issues/$i/severity'),
                ),
                isExpanded: true,
                items: [
                  for (final s in Severity.values)
                    DropdownMenuItem(
                      value: s,
                      child: Text(severityLabel(context, s)),
                    ),
                ],
                onChanged: !enabled
                    ? null
                    : (s) => cubit.input(
                        (o) => o.copyWith(
                          issues: _replace(
                            o.issues,
                            i,
                            o.issues[i].copyWith(severity: s),
                          ),
                        ),
                      ),
              ),
              DropdownButtonFormField<IssueStatus>(
                key: ValueKey('${view.formEpoch}-status-$i'),
                initialValue: d.issues[i].status,
                decoration: _decoration(
                  context,
                  l.issueStatus,
                  _marked(r, '/issues/$i/status'),
                ),
                isExpanded: true,
                items: [
                  for (final s in IssueStatus.values)
                    DropdownMenuItem(
                      value: s,
                      child: Text(issueLabel(context, s)),
                    ),
                ],
                onChanged: !enabled
                    ? null
                    : (s) {
                        if (s != null) {
                          cubit.input(
                            (o) => o.copyWith(
                              issues: _replace(
                                o.issues,
                                i,
                                o.issues[i].copyWith(status: s),
                              ),
                            ),
                          );
                        }
                      },
              ),
            ]),
          if (enabled && d.issues.length < 100)
            AppButton(
              l.add,
              icon: Icons.add,
              secondary: true,
              onPressed: () => cubit.input(
                (o) => o.copyWith(issues: [...o.issues, const IssueInput()]),
              ),
            ),
        ]),
        _Section(l.photos, Icons.photo_camera_outlined, [
          Text(l.photoHint),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in view.photos)
                SizedBox(
                  width: 100,
                  height: 90,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.memory(
                          p.bytes,
                          fit: BoxFit.cover,
                          cacheWidth: 250,
                          errorBuilder: (_, _, _) =>
                              const Icon(Icons.broken_image),
                        ),
                      ),
                      if (enabled)
                        PositionedDirectional(
                          top: 0,
                          end: 0,
                          child: IconButton.filledTonal(
                            onPressed: () => cubit.removePhoto(p.photoId),
                            icon: const Icon(Icons.close),
                            tooltip: l.removePhoto,
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
          if (r.uploadedAttachmentIds.isNotEmpty && r.remoteId != null)
            TextButton.icon(
              icon: const Icon(Icons.attach_file),
              label: Text(
                '${l.attachment} (${r.uploadedAttachmentIds.length})',
              ),
              onPressed: () => context.push('/report/${r.remoteId}'),
            ),
          if (enabled && view.photos.length < 10)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                AppButton(
                  l.camera,
                  icon: Icons.camera_alt_outlined,
                  secondary: true,
                  onPressed: () => cubit.pickPhoto(ImageSource.camera),
                ),
                AppButton(
                  l.gallery,
                  icon: Icons.photo_outlined,
                  secondary: true,
                  onPressed: () => cubit.pickPhoto(ImageSource.gallery),
                ),
              ],
            ),
        ]),
      ],
    );
  }

  static List<T> _replace<T>(List<T> list, int index, T value) =>
      [...list]..[index] = value;
  bool _marked(LocalDraft row, String path) =>
      row.reviewFields.any((p) => path == p || path.startsWith('$p/'));
  InputDecoration _decoration(
    BuildContext context,
    String label,
    bool review,
  ) => InputDecoration(
    labelText: label,
    counterText: '',
    fillColor: review ? const Color(0xfffff4d4) : null,
    helperText: review ? context.l.lowConfidence : null,
    prefixIcon: review
        ? const Icon(Icons.flag_outlined, size: 17, color: Color(0xff825500))
        : null,
  );
  Widget _field(
    BuildContext c,
    DraftView v,
    String path,
    String label,
    String? value,
    bool readOnly,
    ValueChanged<String> onChanged, {
    required int max,
    int lines = 1,
    bool number = false,
  }) => TextFormField(
    key: ValueKey('${v.formEpoch}-$path'),
    initialValue: value,
    readOnly: readOnly,
    maxLength: max,
    minLines: lines,
    maxLines: lines,
    decoration: _decoration(c, label, _marked(v.local, path)),
    keyboardType: number
        ? const TextInputType.numberWithOptions(decimal: true)
        : lines > 1
        ? TextInputType.multiline
        : TextInputType.text,
    onChanged: onChanged,
  );

  Widget _row(
    BuildContext c,
    int i,
    bool enabled,
    VoidCallback remove,
    List<Widget> fields,
  ) => Container(
    decoration: BoxDecoration(
      border: Border.all(color: c.colors.outlineVariant),
      borderRadius: BorderRadius.circular(12),
    ),
    padding: const EdgeInsets.all(10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text('#${i + 1}', style: c.type.labelLarge),
            const Spacer(),
            if (enabled)
              IconButton(
                tooltip: c.l.delete,
                icon: const Icon(Icons.close, size: 18),
                onPressed: remove,
              ),
          ],
        ),
        for (final field in fields)
          Padding(padding: const EdgeInsets.only(top: 7), child: field),
      ],
    ),
  );

  void _remove(DraftCubit cubit, String key, int i) {
    String? move(String path) {
      final parts = path.split('/');
      if (parts.length < 3 || parts[1] != key) return path;
      final index = int.tryParse(parts[2]);
      if (index == i) return null;
      if (index != null && index > i) parts[2] = '${index - 1}';
      return parts.join('/');
    }

    cubit.edit((old) {
      final d = old.draft;
      final next = switch (key) {
        'workItems' => d.copyWith(workItems: [...d.workItems]..removeAt(i)),
        'workers' => d.copyWith(workers: [...d.workers]..removeAt(i)),
        'materials' => d.copyWith(materials: [...d.materials]..removeAt(i)),
        _ => d.copyWith(issues: [...d.issues]..removeAt(i)),
      };
      return old.copyWith(
        draft: next,
        dirty: true,
        reviewFields: old.reviewFields.map(move).whereType<String>().toList(),
        numberText: {
          for (final entry in old.numberText.entries)
            ?move(entry.key): entry.value,
        },
      );
    }, resetForm: true);
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.icon, this.children);
  final String title;
  final IconData icon;
  final List<Widget> children;
  @override
  Widget build(BuildContext c) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(icon, color: c.colors.primary, size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: c.type.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        for (final child in children)
          Padding(padding: const EdgeInsets.only(top: 10), child: child),
      ],
    ),
  );
}
