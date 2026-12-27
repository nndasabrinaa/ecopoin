import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'onboarding_screen.dart';

class RegisterFormScreen extends StatefulWidget {
  const RegisterFormScreen({super.key});

  @override
  State<RegisterFormScreen> createState() => _RegisterFormScreenState();
}

class _RegisterFormScreenState extends State<RegisterFormScreen> {
  static const Color primaryGreen = Color(0xFF2E6F3E);
  static const Color borderGrey = Color(0xFFD0D5DD);
  static const Color textGrey = Color(0xFF667085);
  static const Color hintGrey = Color(0xFF98A2B3);

  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirmPass = true;
  String? _selectedMitra;

  final List<String> _mitraOptions = [
    'Bank Sampah Induk EcoPoin',
    'Mitra Cabang Magelang',
    'Mitra Cabang Yogyakarta',
  ];

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String hint, {Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: hintGrey, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: borderGrey, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: primaryGreen, width: 1.5),
      ),
    );
  }

  void _goToRegisterOnboarding() {
    final name = _usernameController.text.trim();
    final email = _emailController.text.trim();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RegisterOnboardingPagerScreen(
          registeredName: name.isEmpty ? null : name,
          registeredEmail: email.isEmpty ? null : email,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 20,
                    color: Colors.black87,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Image.asset(
                  'assets/images/banner_ecopoin.png',
                  width: 185,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (context, error, stackTrace) {
                    return const Text(
                      'EcoPoin',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: primaryGreen,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _usernameController,
                textInputAction: TextInputAction.next,
                decoration: _decoration('Username'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: _decoration('Email'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePass,
                textInputAction: TextInputAction.next,
                decoration: _decoration(
                  'Password',
                  suffixIcon: IconButton(
                    onPressed: () =>
                        setState(() => _obscurePass = !_obscurePass),
                    icon: Icon(
                      _obscurePass
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: hintGrey,
                      size: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _confirmPasswordController,
                obscureText: _obscureConfirmPass,
                textInputAction: TextInputAction.done,
                decoration: _decoration(
                  'Confirm Password',
                  suffixIcon: IconButton(
                    onPressed: () => setState(
                      () => _obscureConfirmPass = !_obscureConfirmPass,
                    ),
                    icon: Icon(
                      _obscureConfirmPass
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: hintGrey,
                      size: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedMitra,
                hint: const Text(
                  'Pilih Mitra',
                  style: TextStyle(color: hintGrey, fontSize: 14),
                ),
                icon: const Icon(Icons.keyboard_arrow_down, color: hintGrey),
                items: _mitraOptions
                    .map(
                      (mitra) => DropdownMenuItem<String>(
                        value: mitra,
                        child: Text(
                          mitra,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _selectedMitra = value),
                decoration: _decoration('Pilih Mitra'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _goToRegisterOnboarding,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Register',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Center(
                child: Text(
                  'Or Login with',
                  style: TextStyle(
                    color: textGrey,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const SocialLoginRow(),
              const SizedBox(height: 24),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(color: textGrey, fontSize: 13),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Login Now',
                        style: TextStyle(
                          color: primaryGreen,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class RegisterOnboardingPagerScreen extends StatefulWidget {
  final String? registeredName;
  final String? registeredEmail;

  const RegisterOnboardingPagerScreen({
    super.key,
    this.registeredName,
    this.registeredEmail,
  });

  @override
  State<RegisterOnboardingPagerScreen> createState() =>
      _RegisterOnboardingPagerScreenState();
}

class _RegisterOnboardingPagerScreenState
    extends State<RegisterOnboardingPagerScreen> {
  static const Color softMintBg = Color(0xFFDCEFD8);
  static const Color primaryGreen = Color(0xFF2E6F3E);
  static const Color textGrey = Color(0xFF475467);

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_RegisterSlideData> _slides = const [
    _RegisterSlideData(
      title: 'Menabung Dengan Sampah',
      subtitle: 'Mengumpulkan sampah, tanpa terasa saldo\nbertambah',
      imagePath: 'assets/images/ilustrasi_menabung_sampah.png',
      fallbackIcon: Icons.recycling_rounded,
    ),
    _RegisterSlideData(
      title: 'Isi ulang kebutuhan\nrumah tangga',
      subtitle:
          'Mengumpulkan sampah, bisa mengisi ulang sabun yang\nhabis dirumah',
      imagePath: 'assets/images/ilustrasi_isi_ulang.png',
      fallbackIcon: Icons.eco_rounded,
    ),
    _RegisterSlideData(
      title: 'Lingkungan bersih',
      subtitle: 'Lingkungan sekitar menjadi\nbersih dan sehat',
      imagePath: 'assets/images/ilustrasi_lingkungan_bersih.png',
      fallbackIcon: Icons.public_rounded,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }

  void _handleMasuk() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(
            registeredName: widget.registeredName,
            registeredEmail: widget.registeredEmail,
          ),
        ),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softMintBg,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _handleBack,
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 20,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  Image.asset(
                    'assets/images/banner_ecopoin.png',
                    width: 140,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text(
                        'EcoPoin',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: primaryGreen,
                        ),
                      );
                    },
                  ),
                  const Spacer(),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          slide.imagePath,
                          height: 170,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 170,
                              height: 170,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.65),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                slide.fallbackIcon,
                                size: 88,
                                color: primaryGreen,
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 36),
                        Text(
                          slide.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          slide.subtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: textGrey,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 18 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? primaryGreen
                        : primaryGreen.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36.0),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: _handleMasuk,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Masuk',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

class _RegisterSlideData {
  final String title;
  final String subtitle;
  final String imagePath;
  final IconData fallbackIcon;

  const _RegisterSlideData({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.fallbackIcon,
  });
}