import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  bool _showEmailForm = false;
  bool _isLoading = false;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loginWithGoogle() async {
    setState(() => _isLoading = true);
<<<<<<< HEAD

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final success = await authService.loginWithGoogle();

      if (!mounted) return;

=======
    
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final success = await authService.loginWithGoogle();
      
      if (!mounted) return;
      
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      if (success) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        _showErrorSnackBar('Google login failed. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loginWithEmail() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
<<<<<<< HEAD

    setState(() => _isLoading = true);

=======
    
    setState(() => _isLoading = true);
    
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final email = _emailController.text.trim();
      final password = _passwordController.text;
<<<<<<< HEAD

=======
      
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      final success = await authService.loginWithEmail(
        email: email,
        password: password,
      );
<<<<<<< HEAD

      if (!mounted) return;

=======
      
      if (!mounted) return;
      
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      if (success) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        _showErrorSnackBar('Invalid email or password');
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Login failed: ${e.toString()}');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade600,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      // Remove default appBar for a cleaner modern look
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primary.withOpacity(0.8),
              theme.colorScheme.secondary
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Card(
                elevation: 12,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: theme.colorScheme.primary,
<<<<<<< HEAD
                        child: const Icon(Icons.spa, size: 36, color: Colors.white),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Welcome to MindEase',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Personalized meditation & yoga to build a calm habit',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 24),
=======
                        child: const Icon(Icons.self_improvement, size: 36, color: Colors.white),
                      ),
                      const SizedBox(height: 12),
                      Text('Welcome to MindEase', textAlign: TextAlign.center, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('Personalized meditation & yoga to build a calm habit', textAlign: TextAlign.center, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                      const SizedBox(height: 20),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

                      // Social buttons
                      _buildGoogleButton(),
                      const SizedBox(height: 12),

                      // OR divider
<<<<<<< HEAD
                      Row(
                        children: const [
                          Expanded(child: Divider()),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text('or'),
                          ),
                          Expanded(child: Divider()),
                        ],
                      ),
=======
                      Row(children: const [Expanded(child: Divider()), Padding(padding: EdgeInsets.symmetric(horizontal: 8.0), child: Text('or')), Expanded(child: Divider())]),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                      const SizedBox(height: 12),

                      // Toggle email form
                      OutlinedButton(
                        onPressed: () => setState(() => _showEmailForm = !_showEmailForm),
<<<<<<< HEAD
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                        ),
                        child: Text(
                          _showEmailForm ? 'Hide email form' : 'Continue with Email',
                        ),
=======
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14.0)),
                        child: Text(_showEmailForm ? 'Hide email form' : 'Continue with Email'),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                      ),
                      const SizedBox(height: 12),

                      // Animated email form
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: _showEmailForm ? Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _emailController,
<<<<<<< HEAD
                                decoration: InputDecoration(
                                  labelText: 'Email',
                                  prefixIcon: const Icon(Icons.email),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                ),
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) => (v == null || !v.contains('@'))
                                    ? 'Enter a valid email'
                                    : null,
                                enabled: !_isLoading,
=======
                                decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)),
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _passwordController,
<<<<<<< HEAD
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  prefixIcon: const Icon(Icons.lock),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                ),
                                obscureText: true,
                                validator: (v) => (v == null || v.length < 6)
                                    ? 'Minimum 6 characters'
                                    : null,
                                enabled: !_isLoading,
=======
                                decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)),
                                obscureText: true,
                                validator: (v) => (v == null || v.length < 6) ? 'Minimum 6 characters' : null,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                              ),
                              const SizedBox(height: 16),
                              _buildGradientButton(
                                label: _isLoading ? 'Logging in...' : 'Login',
                                onTap: _isLoading ? null : _loginWithEmail,
                              ),
                            ],
                          ),
                        ) : const SizedBox.shrink(),
                      ),

                      const SizedBox(height: 8),
<<<<<<< HEAD
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, '/signup'),
                        child: const Text('Create account'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Forgot password?'),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'By continuing you agree to our Terms & Privacy',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
=======
                      TextButton(onPressed: () => Navigator.pushNamed(context, '/signup'), child: const Text('Create account')),
                      TextButton(onPressed: () {}, child: const Text('Forgot password?')),
                      const SizedBox(height: 8),
                      Text('By continuing you agree to our Terms & Privacy', textAlign: TextAlign.center, style: theme.textTheme.bodySmall),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoogleButton() {
    return InkWell(
      onTap: _isLoading ? null : _loginWithGoogle,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: _isLoading ? Colors.grey[300] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,2))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading)
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
<<<<<<< HEAD
              Image.asset(
                'assets/images/google_logo.png',
                width: 24,
                height: 24,
                errorBuilder: (context, error, stackTrace) => const CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.white,
                  child: Text('G', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
=======
              const CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white,
                child: Text('G', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
              ),
            const SizedBox(width: 12),
            Text(
              _isLoading ? 'Logging in...' : 'Continue with Google',
              style: TextStyle(
                color: _isLoading ? Colors.grey[600] : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientButton({required String label, required VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: onTap == null
              ? const LinearGradient(colors: [Colors.grey, Colors.grey])
              : LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary]),
          borderRadius: BorderRadius.circular(12),
          boxShadow: onTap == null
              ? []
              : [BoxShadow(color: Theme.of(context).colorScheme.primary.withAlpha(77), blurRadius: 8, offset: const Offset(0,4))],
        ),
        child: Center(
          child: onTap == null
              ? const SizedBox(
<<<<<<< HEAD
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
=======
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
              : Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
