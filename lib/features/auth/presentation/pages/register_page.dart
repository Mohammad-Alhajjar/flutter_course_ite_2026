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

/// Registration screen for new BookNest university library members.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key, required this.onRegistered});

  final VoidCallback onRegistered;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _countryCode = Validators.supportedCountryCodes.first;
  bool _acceptedTerms = false;
  bool _showTermsError = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    final formValid = _formKey.currentState!.validate();
    setState(() => _showTermsError = !_acceptedTerms);
    if (!formValid || !_acceptedTerms) {
      return;
    }

    context.read<AuthCubit>().register(
      fullName: _nameController.text,
      countryCode: _countryCode,
      phoneNumber: _phoneController.text,
      password: _passwordController.text,
      email: _emailController.text,
    );
  }

  String _errorMessage(BuildContext context, AppFailureCode code) {
    final l10n = context.l10n;
    return switch (code) {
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
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.backTooltip,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.registerTitle, style: theme.textTheme.titleLarge),
            Text(l10n.registerSubtitle, style: theme.textTheme.labelMedium),
          ],
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listenWhen: (previous, current) =>
              current is AuthAuthenticated || current is AuthFailure,
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              widget.onRegistered();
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

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.fullNameLabel,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceXs),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      autofillHints: const [AutofillHints.name],
                      decoration: InputDecoration(
                        hintText: l10n.fullNameHint,
                        prefixIcon: const Icon(Icons.person_outline_rounded),
                      ),
                      validator: (value) {
                        if ((value ?? '').trim().isEmpty) {
                          return l10n.validationNameRequired;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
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
                      l10n.emailOptionalLabel,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceXs),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                      decoration: InputDecoration(
                        hintText: l10n.emailHint,
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        if (!Validators.isValidOptionalEmail(value ?? '')) {
                          return l10n.validationEmailInvalid;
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
                      decoration: InputDecoration(
                        hintText: l10n.passwordMinHint,
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          tooltip: l10n.togglePasswordVisibility,
                          onPressed: () {
                            setState(
                              () => _obscurePassword = !_obscurePassword,
                            );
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
                    const SizedBox(height: AppTokens.spaceMd),
                    Text(
                      l10n.confirmPasswordLabel,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceXs),
                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        hintText: l10n.confirmPasswordHint,
                        prefixIcon: const Icon(Icons.lock_outline),
                      ),
                      validator: (value) {
                        if (value != _passwordController.text) {
                          return l10n.validationPasswordsMismatch;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _acceptedTerms,
                          onChanged: (value) {
                            setState(() {
                              _acceptedTerms = value ?? false;
                              if (_acceptedTerms) {
                                _showTermsError = false;
                              }
                            });
                          },
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _acceptedTerms = !_acceptedTerms;
                                  if (_acceptedTerms) {
                                    _showTermsError = false;
                                  }
                                });
                              },
                              child: Text(
                                l10n.agreeTerms,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_showTermsError)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: AppTokens.space3,
                          bottom: AppTokens.spaceSm,
                        ),
                        child: Text(
                          l10n.validationTermsRequired,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.error,
                          ),
                        ),
                      ),
                    const SizedBox(height: AppTokens.spaceMd),
                    PrimaryButton(
                      label: l10n.createAccountButton,
                      isLoading: isLoading,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
