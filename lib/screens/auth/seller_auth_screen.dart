import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/auth_service.dart';
import '../../theme/seller_colors.dart';

class SellerAuthScreen extends StatefulWidget {
  const SellerAuthScreen({super.key});

  @override
  State<SellerAuthScreen> createState() => _SellerAuthScreenState();
}

class _SellerAuthScreenState extends State<SellerAuthScreen> {
  bool isLogin = true;
  bool _loading = false;

  bool showLoginPassword = false;
  bool showSignupPassword = false;
  bool showConfirmPassword = false;

  final _storeNameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final AuthService _authService = AuthService();

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  /// 🔥 LOGIN & SIGN-UP FLOW (FIXED)
  Future<void> _handleAuthAction() async {
    if (_loading) return;

    setState(() => _loading = true);

    try {
      if (isLogin) {
        // 🔐 LOGIN
        if (_emailController.text.isEmpty ||
            _passwordController.text.isEmpty) {
          _showMessage('Please enter email and password');
          return;
        }

        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        // ✅ AuthWrapper will auto-redirect

      } else {
        // 📝 SIGN UP
        if (_storeNameController.text.isEmpty ||
            _ownerNameController.text.isEmpty ||
            _emailController.text.isEmpty ||
            _passwordController.text.isEmpty ||
            _confirmPasswordController.text.isEmpty) {
          _showMessage('Please fill all required fields');
          return;
        }

        if (_passwordController.text !=
            _confirmPasswordController.text) {
          _showMessage('Passwords do not match');
          return;
        }

        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        // 🔥 IMPORTANT: DO NOT AUTO-LOGIN AFTER SIGNUP
        await FirebaseAuth.instance.signOut();

        setState(() {
          isLogin = true;
          _passwordController.clear();
          _confirmPasswordController.clear();
        });

        _showMessage(
          'Registration successful. Please login.',
        );
      }
    } on FirebaseAuthException catch (e) {
      _showMessage(e.message ?? 'Authentication failed');
    } finally {
      // 🔥 CRITICAL FIX (prevents button freeze)
      setState(() => _loading = false);
    }
  }

  /// 🔐 GOOGLE SIGN-IN
  Future<void> _handleGoogleSignIn() async {
    try {
      await _authService.signInWithGoogle();
      // ✅ AuthWrapper handles redirect
    } catch (e) {
      _showMessage('Google Sign-In failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBeige,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/Furnature.png',
                  height: 150,
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isLogin
                            ? 'Seller Login'
                            : 'Create Seller Account',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: darkText,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isLogin
                            ? 'Login to manage your store'
                            : 'Register your furniture business',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 24),

                      if (!isLogin)
                        _buildTextField(
                          controller: _storeNameController,
                          label: 'Store Name',
                          icon: Icons.store,
                        ),

                      if (!isLogin) const SizedBox(height: 14),

                      if (!isLogin)
                        _buildTextField(
                          controller: _ownerNameController,
                          label: 'Owner Name',
                          icon: Icons.person,
                        ),

                      if (!isLogin) const SizedBox(height: 14),

                      _buildTextField(
                        controller: _emailController,
                        label: 'Email',
                        icon: Icons.email,
                      ),

                      if (!isLogin) const SizedBox(height: 14),

                      if (!isLogin)
                        _buildTextField(
                          controller: _phoneController,
                          label: 'Phone Number',
                          icon: Icons.phone,
                          keyboardType: TextInputType.phone,
                        ),

                      const SizedBox(height: 14),

                      _buildPasswordField(
                        controller: _passwordController,
                        label: 'Password',
                        show: isLogin
                            ? showLoginPassword
                            : showSignupPassword,
                        onToggle: () {
                          setState(() {
                            isLogin
                                ? showLoginPassword =
                            !showLoginPassword
                                : showSignupPassword =
                            !showSignupPassword;
                          });
                        },
                      ),

                      if (!isLogin) const SizedBox(height: 14),

                      if (!isLogin)
                        _buildPasswordField(
                          controller: _confirmPasswordController,
                          label: 'Confirm Password',
                          show: showConfirmPassword,
                          onToggle: () {
                            setState(() {
                              showConfirmPassword =
                              !showConfirmPassword;
                            });
                          },
                        ),

                      const SizedBox(height: 18),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed:
                          _loading ? null : _handleAuthAction,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: _loading
                              ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                              : Text(
                            isLogin ? 'Login' : 'Sign Up',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton(
                          onPressed: _handleGoogleSignIn,
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/google1.png',
                                height: 22,
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Continue with Google',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      Center(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => isLogin = !isLogin);
                          },
                          child: Text(
                            isLogin
                                ? "Don't have a seller account? Sign Up"
                                : "Already a seller? Login",
                            style: const TextStyle(
                              color: primaryGreen,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        labelText: label,
        filled: true,
        fillColor: const Color(0xFFF7F7F7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool show,
    required VoidCallback onToggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: !show,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.lock),
        labelText: label,
        suffixIcon: IconButton(
          icon:
          Icon(show ? Icons.visibility : Icons.visibility_off),
          onPressed: onToggle,
        ),
        filled: true,
        fillColor: const Color(0xFFF7F7F7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
