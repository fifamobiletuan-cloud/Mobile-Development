import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/auth_service.dart';
import 'main_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shopping_bag, size: 80, color: Colors.white),
              const SizedBox(height: 16),
              const Text(
                'FASHION',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 8,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'STORE',
                style: TextStyle(color: Colors.white70, fontSize: 16, letterSpacing: 4),
              ),
              const SizedBox(height: 80),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppTheme.primary,
                        minimumSize: const Size(double.infinity, 52),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text('LOGIN',
                          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      ),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 52),
                        side: const BorderSide(color: Colors.white),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text('SIGN UP',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameCtrl = TextEditingController(text: 'Mr. Muffin');
  final _emailCtrl = TextEditingController(text: 'mrmuff');
  final _passCtrl = TextEditingController();
  bool _nameValid = true;
  bool _emailValid = false;
  bool _passObscure = true;
  bool _isLoading = false;

  bool _isValidEmail(String v) =>
      RegExp(r'^[\w\.\-]+@[\w\-]+\.[a-z]{2,}$').hasMatch(v);

  Future<void> _handleSignUp() async {
    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng điền đầy đủ thông tin')),
      );
      return;
    }
    if (!_emailValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email không hợp lệ (ví dụ: abc@gmail.com)')),
      );
      return;
    }
    setState(() => _isLoading = true);
    final result = await AuthService.register(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
    );
    setState(() => _isLoading = false);
    if (!mounted) return;
    if (result != null && result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công! Vui lòng đăng nhập.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      final msg = result?['message'] ?? 'Đăng ký thất bại';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppTheme.primary),
      );
    }
  }

  Future<void> _handleSocialLogin(String provider) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    Map<String, dynamic>? result;
    if (provider == 'google') {
      result = await AuthService.signInWithGoogle();
    } else {
      result = await AuthService.signInWithFacebook();
    }

    setState(() => _isLoading = false);
    if (!mounted) return;

    if (result != null && result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công! Vui lòng đăng nhập.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      final msg = result?['message'] ?? 'Đăng ký mạng xã hội thất bại';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppTheme.primary),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 24),
              const Text(
                'Sign up',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1A1A),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 32),
              _CardField(
                label: 'Name',
                controller: _nameCtrl,
                keyboardType: TextInputType.name,
                isValid: _nameValid,
                onChanged: (v) => setState(() => _nameValid = v.trim().length > 2),
              ),
              const SizedBox(height: 12),
              _CardField(
                label: 'Email',
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                isValid: _emailValid,
                onChanged: (v) => setState(() => _emailValid = _isValidEmail(v)),
              ),
              const SizedBox(height: 12),
              _CardField(
                label: 'Password',
                controller: _passCtrl,
                obscureText: _passObscure,
                onChanged: (_) => setState(() {}),
                trailingWidget: GestureDetector(
                  onTap: () => setState(() => _passObscure = !_passObscure),
                  child: Icon(
                    _passObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFFAAAAAA),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'Already have an account?',
                        style: TextStyle(color: AppTheme.greyText, fontSize: 13),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_forward, color: AppTheme.primary, size: 18),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : RedButton(text: 'SIGN UP', onPressed: _handleSignUp),
              const SizedBox(height: 44),
              const Center(
                child: Text(
                  'Or sign up with social account',
                  style: TextStyle(color: AppTheme.greyText, fontSize: 13),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialButton(asset: 'G', onTap: () => _handleSocialLogin('google')),
                  const SizedBox(width: 20),
                  SocialButton(asset: 'f', onTap: () => _handleSocialLogin('facebook')),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController(text: 'muffin.sweet@gmail.com');
  final _passCtrl = TextEditingController();
  bool _emailValid = true;
  bool _passObscure = true;
  bool _isLoading = false;

  bool _isValidEmail(String v) =>
      RegExp(r'^[\w\.\-]+@[\w\-]+\.[a-z]{2,}$').hasMatch(v);

  Future<void> _handleLogin() async {
    if (_emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng điền đầy đủ thông tin')),
      );
      return;
    }
    if (!_emailValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email không hợp lệ (ví dụ: abc@gmail.com)')),
      );
      return;
    }
    setState(() => _isLoading = true);
    final result = await AuthService.login(
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
    );
    setState(() => _isLoading = false);
    if (!mounted) return;
    if (result != null && result['success'] == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } else {
      final msg = result?['message'] ?? 'Đăng nhập thất bại';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppTheme.primary),
      );
    }
  }

  Future<void> _socialLogin(String provider) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    Map<String, dynamic>? accountInfo;
    if (provider == 'google') {
      accountInfo = await AuthService.getGoogleAccount();
    } else {
      accountInfo = await AuthService.getFacebookAccount();
    }

    if (!mounted) return;

    if (accountInfo == null) {
      setState(() => _isLoading = false);
      return; // Người dùng hủy
    }

    final exists = await AuthService.checkSocialAccountExists(
      provider: accountInfo['provider'] ?? provider,
      email: accountInfo['email'] ?? '',
    );

    setState(() => _isLoading = false);
    if (!mounted) return;

    if (!exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bạn chưa có tài khoản. Hãy đăng ký trước!'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    final result = await AuthService.loginSocial(
      provider: accountInfo['provider'] ?? provider,
      providerId: accountInfo['providerId'] ?? '',
      name: accountInfo['name'] ?? '',
      email: accountInfo['email'] ?? '',
      avatarUrl: accountInfo['avatarUrl'] ?? '',
    );
    setState(() => _isLoading = false);
    if (!mounted) return;

    if (result != null && result['success'] == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } else {
      final msg = result?['message'] ?? 'Đăng nhập thất bại';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppTheme.primary),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 24),
              const Text(
                'Login',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1A1A),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 32),
              _CardField(
                label: 'Email',
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                isValid: _emailValid,
                onChanged: (v) => setState(() => _emailValid = _isValidEmail(v)),
              ),
              const SizedBox(height: 12),
              _CardField(
                label: 'Password',
                controller: _passCtrl,
                obscureText: _passObscure,
                onChanged: (_) => setState(() {}),
                trailingWidget: GestureDetector(
                  onTap: () => setState(() => _passObscure = !_passObscure),
                  child: Icon(
                    _passObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFFAAAAAA),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'Forgot your password?',
                        style: TextStyle(color: AppTheme.greyText, fontSize: 13),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_forward, color: AppTheme.primary, size: 18),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : RedButton(text: 'LOGIN', onPressed: _handleLogin),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.center,
                child: GestureDetector(
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const SignUpScreen()),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(color: AppTheme.greyText, fontSize: 13),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Sign up',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const Center(
                child: Text(
                  'Or login with social account',
                  style: TextStyle(color: AppTheme.greyText, fontSize: 13),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialButton(asset: 'G', onTap: () => _socialLogin('google')),
                  const SizedBox(width: 20),
                  SocialButton(asset: 'f', onTap: () => _socialLogin('facebook')),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}


class _CardField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool isValid;
  final bool obscureText;
  final ValueChanged<String> onChanged;
  final Widget? trailingWidget;

  const _CardField({
    required this.label,
    required this.controller,
    required this.onChanged,
    this.keyboardType = TextInputType.text,
    this.isValid = false,
    this.obscureText = false,
    this.trailingWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.only(left: 16, right: 12, top: 10, bottom: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF999999),
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                  ),
                ),
                TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  obscureText: obscureText,
                  onChanged: onChanged,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF1A1A1A),
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.only(top: 4, bottom: 8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (trailingWidget != null)
            trailingWidget!
          else if (isValid)
            const Icon(
              Icons.check,
              color: Color(0xFF4CAF50),
              size: 22,
            ),
        ],
      ),
    );
  }
}


class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController();
  bool _hasError = false;
  bool _isLoading = false;

  Future<void> _handleSend() async {
    final email = _emailCtrl.text.trim();
    if (!email.contains('@')) {
      setState(() => _hasError = true);
      return;
    }

    setState(() {
      _hasError = false;
      _isLoading = true;
    });

    final exists = await AuthService.checkEmailExists(email);

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (!exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email không tồn tại trong hệ thống!'),
          backgroundColor: AppTheme.primary,
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ResetPasswordScreen(email: email)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 16),
              const Text('Forgot password',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
              const SizedBox(height: 24),
              const Text(
                'Please, enter your email address. You will receive a link to create a new password via email.',
                style: TextStyle(color: AppTheme.greyText, height: 1.5),
              ),
              const SizedBox(height: 24),
              _CardField(
                label: 'Email',
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                isValid: !_hasError,
                onChanged: (v) => setState(() => _hasError = !v.contains('@')),
              ),
              if (_hasError)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'Not a valid email address. Should be your@email.com',
                    style: TextStyle(color: AppTheme.primary, fontSize: 11),
                  ),
                ),
              const SizedBox(height: 32),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : RedButton(
                      text: 'SEND',
                      onPressed: _handleSend,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}


class ResetPasswordScreen extends StatefulWidget {
  final String email;
  const ResetPasswordScreen({super.key, required this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  bool _isLoading = false;

  Future<void> _handleReset() async {
    final pass1 = _newPassCtrl.text;
    final pass2 = _confirmPassCtrl.text;

    if (pass1.isEmpty || pass2.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đầy đủ thông tin!')),
      );
      return;
    }

    if (pass1 != pass2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mật khẩu không khớp! Vui lòng nhập lại.'), backgroundColor: AppTheme.primary),
      );
      return;
    }

    setState(() => _isLoading = true);

    final result = await AuthService.resetPassword(widget.email, pass1);

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (result != null && result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đổi mật khẩu thành công! Hãy đăng nhập lại.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      final msg = result?['message'] ?? 'Đổi mật khẩu thất bại';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppTheme.primary),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 16),
              const Text('Reset password',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
              const SizedBox(height: 24),
              _CardField(
                label: 'New Password',
                controller: _newPassCtrl,
                obscureText: true,
                onChanged: (v) {},
              ),
              const SizedBox(height: 12),
              _CardField(
                label: 'Confirm Password',
                controller: _confirmPassCtrl,
                obscureText: true,
                onChanged: (v) {},
              ),
              const SizedBox(height: 32),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : RedButton(
                      text: 'RESET PASSWORD',
                      onPressed: _handleReset,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

