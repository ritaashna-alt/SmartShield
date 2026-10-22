import 'package:flutter/material.dart';

void main() {
  runApp(const SmartShieldApp());
}

/// SmartShield Theme Palette
const Color kNavyPrimary = Color(0xFF0F1E36);
const Color kNavySurface = Color(0xFF1B2A47);
const Color kBackgroundColor = Color(0xFFF4F6FA);
const Color kCardColor = Colors.white;
const Color kEmergencyRed = Color(0xFFE53935);
const Color kSafetyGreen = Color(0xFF10B981);
const Color kWarningAmber = Color(0xFFF59E0B);
const Color kTextPrimary = Color(0xFF0F172A);
const Color kTextSecondary = Color(0xFF64748B);

/// Root Widget managing Authentication state
class SmartShieldApp extends StatefulWidget {
  const SmartShieldApp({super.key});

  @override
  State<SmartShieldApp> createState() => _SmartShieldAppState();
}

class _SmartShieldAppState extends State<SmartShieldApp> {
  bool _isLoggedIn = false;
  String _riderEmail = 'rider@smartshield.safety';

  void _handleLogin(String email) {
    setState(() {
      _riderEmail = email.isNotEmpty ? email : 'rider@smartshield.safety';
      _isLoggedIn = true;
    });
  }

  void _handleLogout() {
    setState(() {
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartShield',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kBackgroundColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kNavyPrimary,
          primary: kNavyPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kNavyPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: _isLoggedIn
          ? SmartShieldHome(
              riderEmail: _riderEmail,
              onLogout: _handleLogout,
            )
          : LoginScreen(onLogin: _handleLogin),
    );
  }
}

/// Rider Login & Authentication Screen
class LoginScreen extends StatefulWidget {
  final ValueChanged<String> onLogin;

  const LoginScreen({super.key, required this.onLogin});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'rider.btech@smartshield.com');
  final _passwordController = TextEditingController(text: 'shield2026');
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onLogin(_emailController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo Badge
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: kNavyPrimary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: kNavyPrimary.withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.shield_rounded,
                      size: 46,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // App Title & Subtitle
                  const Text(
                    'SmartShield',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      color: kNavyPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Smart Helmet Accident Detection & Response',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: kTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Login Form Card
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: kCardColor,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Rider Login',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: kNavyPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Sign in to link safety sensors & monitor rides',
                          style: TextStyle(
                            fontSize: 12,
                            color: kTextSecondary,
                          ),
                        ),
                        const SizedBox(height: 22),

                        // Email Field
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'Rider Email / ID',
                            prefixIcon: const Icon(Icons.email_outlined, color: kNavyPrimary),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            filled: true,
                            fillColor: kBackgroundColor,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your email or rider ID';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Password Field
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock_outline_rounded, color: kNavyPrimary),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: kTextSecondary,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            filled: true,
                            fillColor: kBackgroundColor,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),

                        // Primary Login Button
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton.icon(
                            onPressed: _submitLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kNavyPrimary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 2,
                            ),
                            icon: const Icon(Icons.login_rounded),
                            label: const Text(
                              'Login to SmartShield',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Demo Quick-Access Button for Project Testing
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              widget.onLogin('demo.rider@smartshield.ac.in');
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: kNavyPrimary,
                              side: const BorderSide(color: Color(0xFFCBD5E1)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const Icon(Icons.bolt_rounded, color: kWarningAmber),
                            label: const Text(
                              'Quick Demo Login',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Footer Security Disclaimer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_clock_outlined, size: 16, color: kTextSecondary),
                      const SizedBox(width: 6),
                      Text(
                        'Offline Emergency SOS is always accessible',
                        style: TextStyle(
                          fontSize: 12,
                          color: kTextSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Final Year B.Tech CSE Project • 2026',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Main Screen with Bottom Navigation and Dashboard
class SmartShieldHome extends StatefulWidget {
  final String riderEmail;
  final VoidCallback onLogout;

  const SmartShieldHome({
    super.key,
    required this.riderEmail,
    required this.onLogout,
  });

  @override
  State<SmartShieldHome> createState() => _SmartShieldHomeState();
}

class _SmartShieldHomeState extends State<SmartShieldHome> {
  int _selectedIndex = 0;

  final List<String> _pageTitles = [
    'SmartShield',
    'Ride Monitoring',
    'Accident History',
    'Rider Profile',
  ];

  /// Opens the emergency demonstration dialog.
  void _showSOSDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          icon: const Icon(
            Icons.warning_amber_rounded,
            color: kEmergencyRed,
            size: 48,
          ),
          title: const Text(
            'Emergency SOS (Demonstration)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: const Text(
            'This is a demonstration for testing and evaluation.\n\n'
            'No real emergency message, SMS, or alert has been dispatched to emergency services or contacts.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: kTextSecondary,
              height: 1.4,
            ),
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: kEmergencyRed,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: kNavyPrimary,
                    content: Text(
                      'Demo SOS triggered. No real emergency message was sent.',
                    ),
                    duration: Duration(seconds: 4),
                  ),
                );
              },
              child: const Text('Simulate SOS'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(
              Icons.shield_rounded,
              size: 28,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Text(
              _pageTitles[_selectedIndex],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications panel will be added in a future update.'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifications',
          ),
        ],
      ),
      body: _selectedIndex == 0
          ? _buildHomeDashboard()
          : _selectedIndex == 3
              ? _buildProfilePage()
              : _buildPlaceholderPage(_selectedIndex),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFDCE6FA),
        elevation: 3,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded, color: kNavyPrimary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.two_wheeler_outlined),
            selectedIcon: Icon(Icons.two_wheeler_rounded, color: kNavyPrimary),
            label: 'Ride',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history_rounded, color: kNavyPrimary),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: kNavyPrimary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  /// Builds the Home Dashboard layout with all safety elements.
  Widget _buildHomeDashboard() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            const Text(
              'Welcome, Rider',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: kNavyPrimary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Smart Helmet Accident Detection & Response System',
              style: TextStyle(
                fontSize: 14,
                color: kTextSecondary,
              ),
            ),
            const SizedBox(height: 20),

            // 1. Helmet Hardware Connection Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: kNavySurface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: kNavyPrimary.withValues(alpha: 0.18),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.bluetooth_disabled_rounded,
                        color: Color(0xFF93C5FD),
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'HELMET CONNECTION',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            letterSpacing: 1.1,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: kWarningAmber.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: kWarningAmber, width: 0.8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.circle,
                              color: kWarningAmber,
                              size: 7,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Demo Mode',
                              style: TextStyle(
                                color: kWarningAmber,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'SmartShield Helmet Unit',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Hardware not connected. Using simulated status.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. Rider Safety Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xFFDCFCE7),
                    child: Icon(
                      Icons.health_and_safety_rounded,
                      color: kSafetyGreen,
                      size: 26,
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rider Safety: Normal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: kNavyPrimary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Fall and impact detection active (standby)',
                          style: TextStyle(
                            fontSize: 12,
                            color: kTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.check_circle_rounded,
                    color: kSafetyGreen,
                    size: 22,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // 3. Emergency Assistance Section & Large Red SOS Button
            const Text(
              'Emergency Assistance',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kNavyPrimary,
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: _showSOSDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kEmergencyRed,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(
                  Icons.sos_rounded,
                  size: 32,
                ),
                label: const Text(
                  'EMERGENCY SOS',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 4. System Diagnostics & Status Grid
            const Text(
              'System Diagnostics & Status',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kNavyPrimary,
              ),
            ),
            const SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = (constraints.maxWidth - 12) / 2;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: cardWidth,
                      child: const StatusCard(
                        icon: Icons.location_off_rounded,
                        title: 'GPS Status',
                        value: 'Standby (No Fix)',
                        color: kWarningAmber,
                      ),
                    ),
                    SizedBox(
                      width: cardWidth,
                      child: const StatusCard(
                        icon: Icons.sensors_rounded,
                        title: 'Helmet Sensors',
                        value: 'Demo Standby',
                        color: Color(0xFF2563EB),
                      ),
                    ),
                    SizedBox(
                      width: cardWidth,
                      child: const StatusCard(
                        icon: Icons.battery_unknown_rounded,
                        title: 'Helmet Battery',
                        value: 'Unavailable',
                        color: kTextSecondary,
                      ),
                    ),
                    SizedBox(
                      width: cardWidth,
                      child: const StatusCard(
                        icon: Icons.wifi_off_rounded,
                        title: 'Network Backup',
                        value: 'Local Standby',
                        color: kNavyPrimary,
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            // 5. Recent Accident History
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Accident History',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kNavyPrimary,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedIndex = 2; // Switch to History tab
                    });
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 6),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFFEFF6FF),
                    child: Icon(
                      Icons.verified_user_outlined,
                      color: Color(0xFF2563EB),
                      size: 22,
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'No Recorded Incidents',
                          style: TextStyle(
                            color: kNavyPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Accident logs and alerts will appear here.',
                          style: TextStyle(
                            color: kTextSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Project Footer Info
            const Center(
              child: Column(
                children: [
                  Text(
                    'SmartShield • Ride Safe, Arrive Safe',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: kTextSecondary,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'B.Tech CSE Final Year Project Demonstration',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the Profile Screen displaying rider information and logout
  Widget _buildProfilePage() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            // Rider Avatar & Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 36,
                    backgroundColor: Color(0xFFDCE6FA),
                    child: Icon(
                      Icons.person_rounded,
                      size: 42,
                      color: kNavyPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Alex Rider',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: kNavyPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.riderEmail,
                    style: const TextStyle(
                      fontSize: 13,
                      color: kTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'B.Tech CSE Project Student ID: #SS-2026',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Emergency Contacts Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.contact_phone_rounded, color: kNavyPrimary, size: 22),
                      SizedBox(width: 10),
                      Text(
                        'Primary Emergency Contact',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: kNavyPrimary,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Contact Name:', style: TextStyle(color: kTextSecondary, fontSize: 13)),
                      Text('Guardian / Father', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Phone Number:', style: TextStyle(color: kTextSecondary, fontSize: 13)),
                      Text('+91 98765 43210', style: TextStyle(fontWeight: FontWeight.bold, color: kNavyPrimary, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Blood Group:', style: TextStyle(color: kTextSecondary, fontSize: 13)),
                      Text('O+ Positive', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Logout Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: widget.onLogout,
                style: OutlinedButton.styleFrom(
                  foregroundColor: kEmergencyRed,
                  side: const BorderSide(color: kEmergencyRed),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: const Text(
                  'Log Out of SmartShield',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds placeholder screen for Ride and History tabs.
  Widget _buildPlaceholderPage(int index) {
    final titles = [
      '',
      'Ride Monitoring Screen',
      'Accident History',
      'Rider Profile & Contacts',
    ];

    final descriptions = [
      '',
      'Live ride telemetry, trip timer, speed tracking, and tilt indicators will be integrated here.',
      'Comprehensive log of past ride sessions and simulated accident reports will be displayed here.',
      'Manage emergency contacts, rider personal details, and notification preferences here.',
    ];

    final icons = [
      Icons.home_rounded,
      Icons.two_wheeler_rounded,
      Icons.history_rounded,
      Icons.person_rounded,
    ];

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFDCE6FA),
                shape: BoxShape.circle,
              ),
              child: Icon(icons[index], size: 54, color: kNavyPrimary),
            ),
            const SizedBox(height: 20),
            Text(
              titles[index],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: kNavyPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              descriptions[index],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: kTextSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _selectedIndex = 0; // Return to Home
                });
              },
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text('Back to Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable status card for system diagnostics
class StatusCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const StatusCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: kNavyPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 11,
              color: kTextSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
