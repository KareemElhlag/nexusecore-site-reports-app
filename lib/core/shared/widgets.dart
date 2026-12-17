import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../l10n/app_localizations.dart';
import '../../features/reports/models.dart';
import '../network/result.dart';
import 'locale_cubit.dart';

extension LocalizedContext on BuildContext {
  AppLocalizations get l => AppLocalizations.of(this)!;
  TextTheme get type => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
}

String failureLabel(BuildContext c, FailureKind kind) => switch (kind) {
  FailureKind.offline || FailureKind.uncertain => c.l.networkError,
  FailureKind.auth => c.l.authError,
  FailureKind.forbidden => c.l.forbiddenError,
  FailureKind.missing => c.l.missingError,
  FailureKind.conflict => c.l.conflictError,
  FailureKind.idempotencyConflict => c.l.idempotencyConflictError,
  FailureKind.invalid => c.l.invalidError,
  FailureKind.credits => c.l.creditsError,
  FailureKind.service => c.l.serviceError,
  FailureKind.storage => c.l.storageError,
  FailureKind.demo => c.l.demoError,
};
String statusLabel(BuildContext c, ReportStatus status) => switch (status) {
  ReportStatus.draft => c.l.draftStatus,
  ReportStatus.submitted => c.l.submittedStatus,
  ReportStatus.approved => c.l.approvedStatus,
};
String sourceLabel(BuildContext c, WorkerSource source) => switch (source) {
  WorkerSource.local => c.l.workerSourceLocal,
  WorkerSource.hrEmployee => c.l.workerSourceHr,
  WorkerSource.manual => c.l.workerSourceManual,
};
String severityLabel(BuildContext c, Severity severity) => switch (severity) {
  Severity.low => c.l.low,
  Severity.medium => c.l.medium,
  Severity.high => c.l.high,
  Severity.critical => c.l.critical,
};
String issueLabel(BuildContext c, IssueStatus status) =>
    status == IssueStatus.open ? c.l.issueOpen : c.l.issueResolved;

class AppButton extends StatelessWidget {
  const AppButton(
    this.label, {
    super.key,
    this.onPressed,
    this.icon,
    this.secondary = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool secondary;
  @override
  Widget build(BuildContext context) {
    final child = Text(label);
    if (secondary) {
      return icon == null
          ? OutlinedButton(onPressed: onPressed, child: child)
          : OutlinedButton.icon(
              onPressed: onPressed,
              icon: Icon(icon, size: 18),
              label: child,
            );
    }
    return icon == null
        ? FilledButton(onPressed: onPressed, child: child)
        : FilledButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, size: 18),
            label: child,
          );
  }
}

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: padding, child: child),
  );
}

class AppLoading extends StatelessWidget {
  const AppLoading({super.key});
  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: CircularProgressIndicator(),
    ),
  );
}

class ErrorView extends StatelessWidget {
  const ErrorView(this.text, {super.key, this.retry});
  final String text;
  final VoidCallback? retry;
  @override
  Widget build(BuildContext context) => MessageBanner(
    text,
    icon: Icons.info_outline,
    warning: true,
    action: retry == null
        ? null
        : TextButton(onPressed: retry, child: Text(context.l.retry)),
  );
}

class EmptyState extends StatelessWidget {
  const EmptyState(
    this.text, {
    super.key,
    this.icon = Icons.description_outlined,
  });
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) => AppCard(
    child: Row(
      children: [
        Icon(icon, color: context.colors.primary),
        const SizedBox(width: 12),
        Expanded(child: Text(text)),
      ],
    ),
  );
}

class MessageBanner extends StatelessWidget {
  const MessageBanner(
    this.text, {
    super.key,
    this.icon = Icons.info_outline,
    this.warning = false,
    this.action,
  });
  final String text;
  final IconData icon;
  final bool warning;
  final Widget? action;
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = warning ? colors.onErrorContainer : colors.onSecondaryContainer;
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: warning ? colors.errorContainer : colors.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 21, color: fg),
              const SizedBox(width: 10),
              Expanded(
                child: Text(text, style: TextStyle(color: fg)),
              ),
            ],
          ),
          ?action,
        ],
      ),
    );
  }
}

class PageColumn extends StatelessWidget {
  const PageColumn({
    super.key,
    required this.children,
    this.refresh,
    this.max = 760,
  });
  final List<Widget> children;
  final Future<void> Function()? refresh;
  final double max;
  @override
  Widget build(BuildContext context) {
    final list = LayoutBuilder(
      builder: (context, size) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          (size.maxWidth - max).clamp(0, double.infinity) / 2 + 16,
          12,
          (size.maxWidth - max).clamp(0, double.infinity) / 2 + 16,
          28,
        ),
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            children[i],
          ],
        ],
      ),
    );
    return SafeArea(
      top: false,
      child: refresh == null
          ? list
          : RefreshIndicator(onRefresh: refresh!, child: list),
    );
  }
}

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});
  @override
  Widget build(BuildContext context) => TextButton.icon(
    onPressed: context.read<LocaleCubit>().toggle,
    icon: const Icon(Icons.language, size: 18),
    label: Text(context.l.language),
  );
}

/// For public brand art only. Private report attachments use authenticated bytes and never this disk cache.
class PublicCachedImage extends StatelessWidget {
  const PublicCachedImage({
    super.key,
    required this.httpsUrl,
    this.fit = BoxFit.cover,
  });
  final String httpsUrl;
  final BoxFit fit;
  @override
  Widget build(BuildContext context) =>
      Uri.tryParse(httpsUrl)?.scheme == 'https' && !kIsWeb
      ? CachedNetworkImage(
          imageUrl: httpsUrl,
          fit: fit,
          errorWidget: (_, _, _) => const Icon(Icons.broken_image_outlined),
        )
      : const Icon(Icons.image_outlined);
}

Future<bool> confirmAction(
  BuildContext context,
  String title,
  String message,
  String action,
) async =>
    (await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(action),
          ),
        ],
      ),
    )) ??
    false;
