import 'package:flutter/material.dart';
import '../../core/network/result.dart';
import '../../core/shared/widgets.dart';
import 'models.dart';
import 'reports_repository.dart';

Future<WorkerSelection?> pickWorker(
  BuildContext context,
  ReportsRepository reports,
  String scope,
) => showModalBottomSheet<WorkerSelection>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _WorkerPicker(reports, scope),
);

class _WorkerPicker extends StatefulWidget {
  const _WorkerPicker(this.repo, this.scope);
  final ReportsRepository repo;
  final String scope;
  @override
  State<_WorkerPicker> createState() => _WorkerPickerState();
}

class _WorkerPickerState extends State<_WorkerPicker> {
  final q = TextEditingController();
  bool loading = false;
  bool searched = false;
  List<WorkerSelection> matches = [];
  Failure? failure;
  @override
  void dispose() {
    q.dispose();
    super.dispose();
  }

  Future<void> search() async {
    if (loading || q.text.trim().isEmpty) return;
    setState(() {
      loading = true;
      failure = null;
      matches = [];
    });
    final result = await attempt(
      () => widget.repo.workers(widget.scope, q.text.trim()),
    );
    if (!mounted) return;
    setState(() {
      loading = false;
      searched = true;
      switch (result) {
        case Success(:final value):
          matches = value
              .where((w) => w.id != null && w.source != WorkerSource.manual)
              .toList();
        case Error(:final failure):
          this.failure = failure;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SafeArea(
      top: false,
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * .78,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            0,
            18,
            MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: ListView(
            children: [
              Text(l.workerSearch, style: context.type.titleLarge),
              const SizedBox(height: 6),
              Text(l.workerSearchIntro),
              const SizedBox(height: 12),
              TextField(
                controller: q,
                maxLength: 100,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => search(),
                decoration: InputDecoration(
                  labelText: l.workerName,
                  suffixIcon: IconButton(
                    onPressed: search,
                    tooltip: l.search,
                    icon: const Icon(Icons.search),
                  ),
                ),
              ),
              AppButton(
                l.workerSourceManual,
                icon: Icons.person_add_alt,
                secondary: true,
                onPressed: () => Navigator.pop(
                  context,
                  WorkerSelection(
                    source: WorkerSource.manual,
                    name: optionalText(q.text),
                  ),
                ),
              ),
              if (loading) const AppLoading(),
              if (failure case final f?)
                ErrorView(failureLabel(context, f.kind), retry: search),
              if (searched && failure == null && matches.isEmpty)
                EmptyState(l.noMatches),
              for (final source in [
                WorkerSource.local,
                WorkerSource.hrEmployee,
              ])
                if (matches.any((m) => m.source == source)) ...[
                  const SizedBox(height: 12),
                  Text(
                    sourceLabel(context, source),
                    style: context.type.titleMedium,
                  ),
                  for (final w in matches.where((w) => w.source == source))
                    ListTile(
                      title: Text(w.name ?? ''),
                      subtitle: Text(w.trade ?? ''),
                      onTap: () => Navigator.pop(context, w),
                    ),
                ],
            ],
          ),
        ),
      ),
    );
  }
}
