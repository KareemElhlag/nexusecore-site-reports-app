import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../core/network/result.dart';
import '../../core/shared/widgets.dart';
import '../auth/auth_cubit.dart';
import '../push/push_service.dart';
import 'home_cubit.dart';
import 'local_draft.dart';
import 'models.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.push});
  final PushService push;
  @override
  Widget build(BuildContext context) => BlocBuilder<HomeCubit, HomeState>(
    builder: (context, state) {
      final cubit = context.read<HomeCubit>();
      final l = context.l;
      return Scaffold(
        appBar: AppBar(
          title: Text(l.appName),
          actions: [
            const LanguageButton(),
            if (push.available)
              IconButton(
                tooltip: l.enableNotifications,
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () async {
                  final ok = await push.enable();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          ok
                              ? l.notificationsReady
                              : l.notificationsUnavailable,
                        ),
                      ),
                    );
                  }
                },
              ),
            IconButton(
              tooltip: l.signOut,
              icon: const Icon(Icons.logout),
              onPressed: () async {
                final auth = context.read<AuthCubit>();
                try {
                  await push.deregisterBeforeLogout();
                } finally {
                  await auth.logout();
                }
              },
            ),
            const SizedBox(width: 4),
          ],
        ),
        body: switch (state) {
          HomeInitial() || HomeLoading() => const AppLoading(),
          HomeError(:final failure) => PageColumn(
            children: [
              ErrorView(
                failureLabel(context, failure.kind),
                retry: cubit.refresh,
              ),
            ],
          ),
          HomeLoaded(:final view) => _HomeContents(view),
        },
      );
    },
  );
}

class _HomeContents extends StatelessWidget {
  const _HomeContents(this.view);
  final HomeView view;
  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final cubit = context.read<HomeCubit>();
    final byId = {for (final report in view.reports) report.id: report};
    final local = view.local
        .where(
          (d) =>
              d.remoteId == null ||
              d.queued ||
              d.dirty ||
              !byId.containsKey(d.remoteId),
        )
        .toList();
    final pendingIds = local.map((d) => d.remoteId).whereType<String>().toSet();
    final rows = view.reports.where((r) => !pendingIds.contains(r.id));
    return PageColumn(
      refresh: cubit.refresh,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: context.colors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.homeTitle,
                style: context.type.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l.homeIntro,
                style: context.type.bodyLarge?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: context.colors.primary,
                ),
                onPressed: () => context.push('/draft/${const Uuid().v4()}'),
                icon: const Icon(Icons.add),
                label: Text(l.newReport),
              ),
            ],
          ),
        ),
        if (view.storageError) ErrorView(l.storageError),
        if (local.isNotEmpty) ...[
          _SectionTitle(l.localDrafts, Icons.phone_android_outlined),
          for (final d in local)
            AppCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                title: Text(
                  d.projectName ?? l.draftTitle,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${d.draft.reportDate}\n${_localStatus(context, d)}',
                ),
                isThreeLine: true,
                leading: Icon(
                  d.blocked != null
                      ? Icons.warning_amber
                      : d.queued
                      ? Icons.cloud_upload_outlined
                      : Icons.edit_note,
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  textDirection: TextDirection.ltr,
                ),
                onTap: () => context.push('/draft/${d.id}'),
              ),
            ),
        ],
        Row(
          children: [
            Expanded(
              child: _SectionTitle(l.serverReports, Icons.cloud_outlined),
            ),
            IconButton(
              onPressed: cubit.refresh,
              tooltip: l.refresh,
              icon: const Icon(Icons.refresh),
            ),
            TextButton.icon(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) =>
                    BlocProvider.value(value: cubit, child: _Filters(view)),
              ),
              icon: const Icon(Icons.filter_list),
              label: Text(l.filter),
            ),
          ],
        ),
        if (view.status != null ||
            view.from != null ||
            view.to != null ||
            view.project != null)
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              if (view.status case final status?)
                Chip(label: Text(statusLabel(context, status))),
              if (view.project case final project?)
                Chip(
                  label: Text(
                    view.projects
                            .where((p) => p.id == project)
                            .firstOrNull
                            ?.name ??
                        l.project,
                  ),
                ),
              if (view.from case final from?)
                Chip(label: Text('${l.fromDate} $from')),
              if (view.to case final to?) Chip(label: Text('${l.toDate} $to')),
              TextButton(onPressed: cubit.filter, child: Text(l.clearFilters)),
            ],
          ),
        if (view.failure case final failure?)
          ErrorView(failureLabel(context, failure.kind), retry: cubit.refresh),
        if (view.loading) const LinearProgressIndicator(),
        if (rows.isEmpty && !view.loading && view.failure == null)
          EmptyState(l.noReports),
        for (final r in rows)
          AppCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              title: Text(
                r.projectName,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(r.reportDate),
              trailing: StatusChip(r.status),
              onTap: () => context.push('/report/${r.id}'),
            ),
          ),
        if (view.more)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              l.loadMore,
              secondary: true,
              onPressed: view.loading
                  ? null
                  : () => cubit.refresh(append: true),
            ),
          ),
      ],
    );
  }
}

String _localStatus(BuildContext c, LocalDraft d) => switch (d.blocked) {
  FailureKind.uncertain => c.l.uncertainWrite,
  final kind? => failureLabel(c, kind),
  null => switch (d.intent) {
    SyncIntent.save => c.l.queuedSave,
    SyncIntent.submit => c.l.queuedSubmit,
    SyncIntent.local =>
      d.remoteId == null || d.dirty ? c.l.localOnly : c.l.savedRemote,
  },
};

class StatusChip extends StatelessWidget {
  const StatusChip(this.status, {super.key});
  final ReportStatus status;
  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (status) {
      ReportStatus.draft => (const Color(0xffeef1ef), const Color(0xff385247)),
      ReportStatus.submitted => (
        const Color(0xffffedc5),
        const Color(0xff744a00),
      ),
      ReportStatus.approved => (
        const Color(0xffd9f2e1),
        const Color(0xff175238),
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        statusLabel(context, status),
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text, this.icon);
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 20, color: context.colors.primary),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          text,
          style: context.type.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    ],
  );
}

class _Filters extends StatefulWidget {
  const _Filters(this.view);
  final HomeView view;
  @override
  State<_Filters> createState() => _FiltersState();
}

class _FiltersState extends State<_Filters> {
  late ReportStatus? status = widget.view.status;
  late String? project = widget.view.project;
  late String? from = widget.view.from;
  late String? to = widget.view.to;
  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return AlertDialog(
      title: Text(l.filter),
      scrollable: true,
      content: SizedBox(
        width: 320,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<ReportStatus>(
              initialValue: status,
              decoration: InputDecoration(labelText: l.allStatuses),
              items: [
                DropdownMenuItem(child: Text(l.allStatuses)),
                for (final s in ReportStatus.values)
                  DropdownMenuItem(
                    value: s,
                    child: Text(statusLabel(context, s)),
                  ),
              ],
              onChanged: (v) => setState(() => status = v),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: project,
              decoration: InputDecoration(labelText: l.project),
              isExpanded: true,
              items: [
                DropdownMenuItem(child: Text(l.allProjects)),
                for (final p in widget.view.projects)
                  DropdownMenuItem(value: p.id, child: Text(p.name)),
              ],
              onChanged: (v) => setState(() => project = v),
            ),
            const SizedBox(height: 12),
            AppButton(
              '${l.fromDate}${from == null ? '' : ' $from'}',
              secondary: true,
              onPressed: () async {
                final date = await chooseDate(context, from);
                if (mounted && date != null) {
                  setState(() {
                    from = date;
                    if (to != null && to!.compareTo(date) < 0) to = null;
                  });
                }
              },
            ),
            const SizedBox(height: 8),
            AppButton(
              '${l.toDate}${to == null ? '' : ' $to'}',
              secondary: true,
              onPressed: () async {
                final date = await chooseDate(context, to, minimum: from);
                if (mounted && date != null) setState(() => to = date);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () {
            unawaited(
              context.read<HomeCubit>().filter(
                status: status,
                project: project,
                from: from,
                to: to,
              ),
            );
            Navigator.pop(context);
          },
          child: Text(l.apply),
        ),
      ],
    );
  }
}

Future<String?> chooseDate(
  BuildContext context,
  String? current, {
  String? minimum,
}) async {
  final first = DateTime.tryParse(minimum ?? '') ?? DateTime(2000);
  final seed = DateTime.tryParse(current ?? '') ?? DateTime.now();
  final date = await showDatePicker(
    context: context,
    firstDate: first,
    lastDate: DateTime(2100),
    initialDate: seed.isBefore(first) ? first : seed,
  );
  return date == null ? null : dateOnly(date);
}
