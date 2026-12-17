import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/network/result.dart';
import '../../core/shared/widgets.dart';
import 'home_page.dart';
import 'draft_store.dart';
import 'models.dart';
import 'reports_repository.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({
    super.key,
    required this.scope,
    required this.id,
    required this.repository,
    required this.store,
  });
  final String scope, id;
  final ReportsRepository repository;
  final DraftStore store;
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<Result<ReportDetail>> future = fetch();
  Future<Result<ReportDetail>> fetch() =>
      attempt(() => widget.repository.get(widget.scope, widget.id));
  void reload() => setState(() => future = fetch());

  Future<void> attachment(String id) async {
    final future = attempt(
      () => widget.repository.download(widget.scope, widget.id, id),
    );
    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(c.l.attachment),
        content: SizedBox(
          width: 420,
          child: FutureBuilder(
            future: future,
            builder: (c, snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox(height: 100, child: AppLoading());
              }
              return switch (snapshot.data!) {
                Error(:final failure) => ErrorView(
                  failureLabel(c, failure.kind),
                ),
                Success(:final value) => ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 420),
                  child: Image.memory(
                    value.bytes,
                    fit: BoxFit.contain,
                    cacheWidth: 1000,
                    errorBuilder: (_, _, _) =>
                        Text(c.l.attachmentPreviewUnavailable),
                  ),
                ),
              };
            },
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(c.l.close)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext c) => Scaffold(
    appBar: AppBar(title: Text(c.l.reportDetails)),
    body: FutureBuilder<Result<ReportDetail>>(
      future: future,
      builder: (c, snapshot) {
        if (!snapshot.hasData) return const AppLoading();
        final value = snapshot.data!;
        if (value case Error(:final failure)) {
          return PageColumn(
            children: [ErrorView(failureLabel(c, failure.kind), retry: reload)],
          );
        }
        final detail = (value as Success<ReportDetail>).value;
        final row = detail.report;
        final l = c.l;
        return PageColumn(
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(row.projectName, style: c.type.headlineSmall),
                  const SizedBox(height: 8),
                  StatusChip(row.status),
                  const SizedBox(height: 10),
                  Text('${l.reportDate}: ${row.reportDate}'),
                  Text('${l.manpower}: ${row.manpowerCount}'),
                  if (detail.weather case final weather?)
                    Text('${l.weather}: $weather'),
                  if (detail.generalNotes case final notes?)
                    Text('${l.notes}: $notes'),
                  if (row.status == ReportStatus.draft) ...[
                    const SizedBox(height: 10),
                    AppButton(
                      l.edit,
                      icon: Icons.edit_outlined,
                      onPressed: () async {
                        try {
                          final drafts = await widget.store.list(widget.scope);
                          final local = drafts
                              .where((r) => r.remoteId == row.id)
                              .firstOrNull;
                          if (!c.mounted) return;
                          await c.push(
                            local != null
                                ? '/draft/${local.id}'
                                : '/draft/remote-${row.id}?report=${row.id}',
                          );
                          if (mounted) reload();
                        } catch (_) {
                          if (c.mounted) {
                            ScaffoldMessenger.of(c).showSnackBar(
                              SnackBar(content: Text(c.l.storageError)),
                            );
                          }
                        }
                      },
                    ),
                  ],
                ],
              ),
            ),
            if (detail.lastRejectionReason case final reason?)
              MessageBanner('${l.returnedTitle}: $reason', warning: true),
            if (detail.workItems.isNotEmpty)
              _group(c, l.workItems, [
                for (final w in detail.workItems) _line(w.title, w.details),
              ]),
            if (detail.workers.isNotEmpty)
              _group(c, l.workers, [
                for (final w in detail.workers)
                  _line(
                    w.name ?? '',
                    '${w.trade ?? ''} • ${sourceLabel(c, w.source)}',
                  ),
              ]),
            if (detail.materials.isNotEmpty)
              _group(c, l.materials, [
                for (final m in detail.materials)
                  _line(m.name, '${m.quantity ?? ''} ${m.unit ?? ''}'),
              ]),
            if (detail.issues.isNotEmpty)
              _group(c, l.issues, [
                for (final i in detail.issues)
                  _line(
                    i.title,
                    [
                      if (i.severity case final s?) severityLabel(c, s),
                      issueLabel(c, i.status),
                      ?i.details,
                    ].join(' • '),
                  ),
              ]),
            if (detail.attachmentIds.isNotEmpty)
              _group(c, l.photos, [
                for (var i = 0; i < detail.attachmentIds.length; i++)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.attach_file),
                    title: Text('${l.attachment} ${i + 1}'),
                    onTap: () => attachment(detail.attachmentIds[i]),
                  ),
              ]),
          ],
        );
      },
    ),
  );
  Widget _line(String name, String? text) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(name),
    subtitle: text == null ? null : Text(text),
    dense: true,
  );
  Widget _group(BuildContext c, String name, List<Widget> children) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: c.type.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        ...children,
      ],
    ),
  );
}
