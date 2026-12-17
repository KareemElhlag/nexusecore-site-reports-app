import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/shared/widgets.dart';
import 'auth_cubit.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _key = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();
  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_key.currentState!.validate()) {
      context.read<AuthCubit>().login(_username.text.trim(), _password.text);
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(actions: const [LanguageButton(), SizedBox(width: 8)]),
    body: BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final l = context.l;
        final busy = state is AuthLoading;
        return PageColumn(
          max: 490,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: context.colors.primary,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.domain_outlined,
                    size: 39,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 22),
                  Text(
                    l.brand,
                    style: const TextStyle(
                      color: Color(0xffd0eddd),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    l.appName,
                    style: context.type.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l.loginIntro,
                    style: context.type.bodyLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            AppCard(
              child: Form(
                key: _key,
                child: AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l.loginTitle,
                        style: context.type.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _username,
                        enabled: !busy,
                        decoration: InputDecoration(labelText: l.username),
                        autofillHints: const [AutofillHints.username],
                        textInputAction: TextInputAction.next,
                        validator: (v) => v?.trim().isNotEmpty == true
                            ? null
                            : l.requiredValue,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _password,
                        enabled: !busy,
                        obscureText: true,
                        decoration: InputDecoration(labelText: l.password),
                        autofillHints: const [AutofillHints.password],
                        validator: (v) =>
                            v?.isNotEmpty == true ? null : l.requiredValue,
                        onFieldSubmitted: (_) => _submit(),
                      ),
                      if (state case AuthError(:final failure)) ...[
                        const SizedBox(height: 12),
                        ErrorView(failureLabel(context, failure.kind)),
                      ],
                      const SizedBox(height: 18),
                      if (busy)
                        const AppLoading()
                      else
                        AppButton(
                          l.signIn,
                          icon: Icons.login,
                          onPressed: _submit,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}
