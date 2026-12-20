import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/errors/app_failure.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/phone_number_field.dart';

/// Phone number and password sign-in screen for BookNest.
class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    required this.onAuthenticated,
    required this.onOpenRegister,
  });

  final VoidCallback onAuthenticated;
  final VoidCallback onOpenRegister;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController(text: '50 482 9104');
  final _passwordController = TextEditingController(text: 'password123');

  String _countryCode = Validators.supportedCountryCodes.first;
  bool _obscurePassword = true;
  bool _rememberMe = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    context.read<AuthCubit>().signIn(
      countryCode: _countryCode,
      phoneNumber: _phoneController.text,
      password: _passwordController.text,
      rememberMe: _rememberMe,
    );
  }

  String _errorMessage(BuildContext context, AppFailureCode code) {
    final l10n = context.l10n;
    return switch (code) {
      AppFailureCode.invalidCredentials => l10n.authInvalidCredentials,
      AppFailureCode.phoneAlreadyRegistered => l10n.authPhoneAlreadyRegistered,
      _ => l10n.authGenericError,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listenWhen: (previous, current) =>
              current is AuthAuthenticated || current is AuthFailure,
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              widget.onAuthenticated();
            } else if (state is AuthFailure) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text(_errorMessage(context, state.code))),
                );
            }
          },
          builder: (context, state) {
            final isLoading = state is AuthLoading;

            return LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight:
                          constraints.maxHeight - (AppTokens.spaceMd * 2),
                    ),
                    child: IntrinsicHeight(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: AppTokens.spaceMd),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: AppTokens.borderRadiusMd,
                                ),
                                child: Icon(
                                  Icons.menu_book_rounded,
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppTokens.spaceSm),
                            Text(
                              l10n.loginTitle,
                              style: theme.textTheme.headlineLarge,
                            ),
                            const SizedBox(height: AppTokens.spaceXs),
                            Text(
                              l10n.loginSubtitle,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: AppTokens.spaceMd),
                            Container(
                              padding: const EdgeInsets.all(AppTokens.space3),
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer.withValues(
                                  alpha: 0.55,
                                ),
                                borderRadius: AppTokens.borderRadiusDefault,
                                border: Border.all(
                                  color: colorScheme.primary.withValues(
                                    alpha: 0.2,
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.info_outline_rounded,
                                    size: 18,
                                    color: colorScheme.onPrimaryContainer,
                                  ),
                                  const SizedBox(width: AppTokens.spaceSm),
                                  Expanded(
                                    child: Text(
                                      l10n.demoAuthBanner,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color:
                                                colorScheme.onPrimaryContainer,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppTokens.spaceLg),
                            PhoneNumberField(
                              controller: _phoneController,
                              countryCode: _countryCode,
                              onCountryCodeChanged: (value) {
                                setState(() => _countryCode = value);
                              },
                              validator: (value) {
                                if (!Validators.isValidPhone(value ?? '')) {
                                  return l10n.validationPhoneInvalid;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: AppTokens.spaceMd),
                            Text(
                              l10n.passwordLabel,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: AppTokens.spaceXs),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              autofillHints: const [AutofillHints.password],
                              decoration: InputDecoration(
                                hintText: l10n.passwordHint,
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  tooltip: l10n.togglePasswordVisibility,
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (!Validators.isValidPassword(value ?? '')) {
                                  return l10n.validationPasswordMin;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: AppTokens.spaceSm),
                            Row(
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  onChanged: (value) {
                                    setState(
                                      () => _rememberMe = value ?? false,
                                    );
                                  },
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(
                                        () => _rememberMe = !_rememberMe,
                                      );
                                    },
                                    child: Text(
                                      l10n.rememberMe,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: colorScheme.onSurface,
                                          ),
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context)
                                      ..hideCurrentSnackBar()
                                      ..showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            l10n.forgotPasswordUnavailable,
                                          ),
                                        ),
                                      );
                                  },
                                  child: Text(l10n.forgotPassword),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppTokens.spaceMd),
                            PrimaryButton(
                              label: l10n.signInButton,
                              isLoading: isLoading,
                              onPressed: _submit,
                            ),
                            const Spacer(),
                            const SizedBox(height: AppTokens.spaceLg),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  l10n.newToBookNest,
                                  style: theme.textTheme.bodyMedium,
                                ),
                                TextButton(
                                  onPressed: widget.onOpenRegister,
                                  child: Text(l10n.createAccountLink),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
