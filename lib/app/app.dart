import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../core/shared/locale_cubit.dart';
import '../features/auth/auth_cubit.dart';
import '../features/auth/login_page.dart';
import '../features/auth/session_store.dart';
import '../features/push/push_service.dart';
import '../features/reports/detail_page.dart';
import '../features/reports/draft_cubit.dart';
import '../features/reports/draft_page.dart';
import '../features/reports/draft_store.dart';
import '../features/reports/home_cubit.dart';
import '../features/reports/home_page.dart';
import '../features/reports/local_draft.dart';
import '../features/reports/reports_repository.dart';
import '../features/reports/sync_queue.dart';
import '../l10n/app_localizations.dart';
import 'injection.dart';
import 'theme.dart';

class SiteReportsApp extends StatefulWidget {
  const SiteReportsApp({super.key});
  @override
  State<SiteReportsApp> createState() => _SiteReportsAppState();
}

class _SiteReportsAppState extends State<SiteReportsApp>
    with WidgetsBindingObserver {
  final auth = services<AuthCubit>();
  final session = services<SessionStore>();
  final queue = services<SyncQueue>();
  final push = services<PushService>();
  final repo = services<ReportsRepository>();
  final store = services<DraftStore>();
  final refresh = _RouterRefresh();
  final scaffold = GlobalKey<ScaffoldMessengerState>();
  late final StreamSubscription<AuthState> authSub;
  late final StreamSubscription<QueueEvent> queueSub;
  late final StreamSubscription<ReportPush> pushSub;
  String? lastScope;
  static final uuid = RegExp(
    r'^[0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$',
  );

  late final GoRouter router = GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (_, state) {
      final scope = session.current?.scope;
      if (scope == null) return state.uri.path == '/login' ? null : '/login';
      if (state.uri.path == '/login') return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginPage()),
      GoRoute(
        path: '/',
        builder: (c, _) {
          final scope = session.current?.scope;
          if (scope == null) return const LoginPage();
          return BlocProvider(
            key: ValueKey(scope),
            create: (_) => HomeCubit(scope, repo, store, queue)..start(),
            child: HomePage(push: push),
          );
        },
      ),
      GoRoute(
        path: '/report/:id',
        builder: (c, state) {
          final scope = session.current?.scope;
          final id = state.pathParameters['id']!;
          if (scope == null) return const LoginPage();
          if (!uuid.hasMatch(id)) return const _NotFound();
          return DetailPage(
            key: ValueKey('$scope/$id'),
            scope: scope,
            id: id,
            repository: repo,
            store: store,
          );
        },
      ),
      GoRoute(
        path: '/draft/:local',
        builder: (c, state) {
          final scope = session.current?.scope;
          final id = state.pathParameters['local']!;
          final hinted = state.uri.queryParameters['report'];
          final remote =
              hinted != null && uuid.hasMatch(hinted) && id == 'remote-$hinted'
              ? hinted
              : null;
          if (scope == null) return const LoginPage();
          if (!uuid.hasMatch(id) &&
              !(id.startsWith('remote-') && uuid.hasMatch(id.substring(7)))) {
            return const _NotFound();
          }
          return BlocProvider(
            key: ValueKey('$scope/$id'),
            create: (_) =>
                DraftCubit(scope, id, remote, store, repo, queue)..load(),
            child: DraftPage(repository: repo),
          );
        },
      ),
    ],
    errorBuilder: (_, _) => const _NotFound(),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    lastScope = session.current?.scope;
    authSub = auth.stream.listen((_) {
      final now = session.current?.scope;
      if (now == lastScope) return;
      lastScope = now;
      refresh.changed();
    });
    queueSub = queue.completed.stream.listen((event) {
      if (session.current?.scope != event.scope) return;
      final c = scaffold.currentContext;
      if (c == null || !c.mounted) return;
      final l = AppLocalizations.of(c)!;
      scaffold.currentState?.showSnackBar(
        SnackBar(
          content: Text(
            event.intent == SyncIntent.submit
                ? l.submittedMessage
                : l.savedMessage,
          ),
        ),
      );
    });
    pushSub = push.events.stream.listen((event) {
      if (session.current?.scope != event.scope) return;
      if (event.open) {
        router.push('/report/${event.reportId}');
        return;
      }
      final c = scaffold.currentContext;
      if (c == null || !c.mounted) return;
      final l = AppLocalizations.of(c)!;
      scaffold.currentState?.showSnackBar(
        SnackBar(
          content: Text(l.reportChanged),
          action: SnackBarAction(
            label: l.openReport,
            onPressed: () => unawaited(push.openTap(event.payload)),
          ),
        ),
      );
    });
    queue.start();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(push.start()),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) =>
      queue.setActive(state == AppLifecycleState.resumed);
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(authSub.cancel());
    unawaited(queueSub.cancel());
    unawaited(pushSub.cancel());
    router.dispose();
    refresh.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider.value(value: auth),
      BlocProvider.value(value: services<LocaleCubit>()),
    ],
    child: BlocBuilder<LocaleCubit, Locale>(
      builder: (c, locale) => MaterialApp.router(
        locale: locale,
        debugShowCheckedModeBanner: false,
        theme: appTheme(),
        routerConfig: router,
        scaffoldMessengerKey: scaffold,
        onGenerateTitle: (c) => AppLocalizations.of(c)!.appName,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
}

class _NotFound extends StatelessWidget {
  const _NotFound();
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: TextButton(
        onPressed: () => context.go('/'),
        child: Text(AppLocalizations.of(context)!.homeTitle),
      ),
    ),
  );
}

class _RouterRefresh extends ChangeNotifier {
  void changed() => notifyListeners();
}
