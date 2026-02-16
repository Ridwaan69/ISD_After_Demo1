// lib/signup_screen.dart
import 'package:flutter/material.dart';
import 'app_localizations.dart';

// SUPABASE ADDITION for option A
import 'package:supabase_flutter/supabase_flutter.dart';

const _aqua = Color(0xFFBDEDF0);
const _deepBlue = Color(0xFF146C72);

InputDecoration _authInput(String label) => InputDecoration(
  labelText: label,
  filled: true,
  fillColor: Colors.white,
  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  enabledBorder: const OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(12)),
    borderSide: BorderSide(color: Color(0xFFDFE9EB)),
  ),
  focusedBorder: const OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(12)),
    borderSide: BorderSide(color: _deepBlue, width: 1.6),
  ),
);

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _pw = TextEditingController();
  final _pw2 = TextEditingController();
  bool _loading = false;

  // SUPABASE ADDITION (SAFE TO KEEP)
  final _supabase = Supabase.instance.client;

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    _email.dispose();
    _pw.dispose();
    _pw2.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      // =========================================================
      // SUPABASE ADDITION (CORE LOGIC)
      // This creates the user in Supabase Auth
      // =========================================================
      final authResponse = await _supabase.auth.signUp(
        email: _email.text.trim(),
        password: _pw.text,
      );

      final user = authResponse.user;

      if (user == null) {
        throw Exception('User creation failed');
      }

      // =========================================================
      // SUPABASE ADDITION (OPTIONAL BUT RECOMMENDED)
      // Store extra profile data in user_profiles table
      // =========================================================
      await _supabase.from('user_profiles').insert({
        'id': user.id, // must match auth.users.id
        'first_name': _first.text.trim(),
        'last_name': _last.text.trim(),
        'role': 'customer', //default role == customer
      });

      // =========================================================
      // EXISTING FLOW (UNCHANGED)
      // =========================================================
      if (!mounted) return;
      setState(() => _loading = false);

      Navigator.pushReplacementNamed(context, '/login/customer');
    } catch (e) {
      // =========================================================
      // SUPABASE ERROR HANDLING (MINIMAL, NON-BREAKING)
      // =========================================================
      if (!mounted) return;
      setState(() => _loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: _aqua,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                color: _aqua,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                margin: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 28,
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 26, 22, 18),
                  child: Form(
                    key: _form,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          t.createAccountTitle,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: _deepBlue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Icon(
                          Icons.account_circle_outlined,
                          size: 96,
                          color: _deepBlue,
                        ),
                        const SizedBox(height: 12),

                        LayoutBuilder(
                          builder: (context, c) {
                            final twoCols = c.maxWidth >= 360;
                            return twoCols
                                ? Row(
                                    children: [
                                      Expanded(
                                        child: TextFormField(
                                          controller: _first,
                                          decoration: _authInput(t.firstName),
                                          validator: (v) =>
                                              (v == null || v.trim().isEmpty)
                                              ? t.required
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: TextFormField(
                                          controller: _last,
                                          decoration: _authInput(t.lastName),
                                          validator: (v) =>
                                              (v == null || v.trim().isEmpty)
                                              ? t.required
                                              : null,
                                        ),
                                      ),
                                    ],
                                  )
                                : Column(
                                    children: [
                                      TextFormField(
                                        controller: _first,
                                        decoration: _authInput(t.firstName),
                                        validator: (v) =>
                                            (v == null || v.trim().isEmpty)
                                            ? t.required
                                            : null,
                                      ),
                                      const SizedBox(height: 10),
                                      TextFormField(
                                        controller: _last,
                                        decoration: _authInput(t.lastName),
                                        validator: (v) =>
                                            (v == null || v.trim().isEmpty)
                                            ? t.required
                                            : null,
                                      ),
                                    ],
                                  );
                          },
                        ),

                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _email,
                          decoration: _authInput(t.email),
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) {
                            if (v == null || v.trim().isEmpty)
                              return t.required;
                            if (!v.contains('@')) return t.enterValidEmail;
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _pw,
                          decoration: _authInput(t.password),
                          obscureText: true,
                          validator: (v) => (v == null || v.length < 6)
                              ? t.min6Characters
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _pw2,
                          decoration: _authInput(t.reenterPassword),
                          obscureText: true,
                          validator: (v) {
                            if (v == null || v.isEmpty)
                              return t.confirmPassword;
                            if (v != _pw.text) return t.passwordsDoNotMatch;
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Expanded(
                              child: FilledButton(
                                onPressed: _loading ? null : _submit,
                                child: _loading
                                    ? const SizedBox(
                                        height: 18,
                                        width: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Text(t.register),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _loading
                                    ? null
                                    : () => Navigator.pop(context),
                                child: Text(t.cancel.toUpperCase()),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              t.alreadyHaveAccount,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: _deepBlue,
                              ),
                            ),
                            TextButton(
                              onPressed: _loading
                                  ? null
                                  : () => Navigator.pushReplacementNamed(
                                      context,
                                      '/login/customer',
                                    ),
                              child: Text(t.login),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
