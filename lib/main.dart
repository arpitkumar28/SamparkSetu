import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const SamparkSetuApp());
}

class SamparkSetuApp extends StatelessWidget {
  const SamparkSetuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SamparkSetu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          primary: const Color(0xFF1565C0),
          secondary: const Color(0xFF2E7D32),
          surface: const Color(0xFFF8F9FA),
        ),
        fontFamily: 'Inter',
      ),
      home: const LandingPage(),
    );
  }
}

// --- LANDING PAGE ---

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1565C0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            children: [
              const Spacer(flex: 3),
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    ),
                    ...List.generate(5, (index) {
                      final angles = [0.0, 1.2, 2.4, 3.6, 4.8];
                      return Transform.translate(
                        offset: Offset.fromDirection(angles[index], 35),
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        ),
                      );
                    }),
                    CustomPaint(
                      size: const Size(80, 80),
                      painter: LogoPainter(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'SamparkSetu',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: -1,
                ),
              ),
              const Text(
                'Unified Civic Redressal Ecosystem',
                style: TextStyle(fontSize: 16, color: Colors.white70, fontWeight: FontWeight.w400),
              ),
              const Spacer(flex: 4),
              _buildLoginBtn(
                context,
                'Citizen Login',
                Icons.account_circle,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CitizenHome())),
                isPrimary: true,
              ),
              const SizedBox(height: 16),
              _buildLoginBtn(
                context,
                'Municipal Official',
                Icons.shield_outlined,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OfficialHome())),
                isPrimary: false,
              ),
              const SizedBox(height: 32),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_awesome, color: Colors.white54, size: 14),
                  SizedBox(width: 8),
                  Text(
                    'AI-Powered by Gemini Vision',
                    style: TextStyle(fontSize: 12, color: Colors.white54, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginBtn(BuildContext context, String label, IconData icon, VoidCallback onTap, {required bool isPrimary}) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: isPrimary
          ? ElevatedButton.icon(
              onPressed: onTap,
              icon: Icon(icon, color: const Color(0xFF1565C0)),
              label: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF1565C0),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
              ),
            )
          : OutlinedButton.icon(
              onPressed: onTap,
              icon: Icon(icon, color: Colors.white),
              label: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white, width: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
    );
  }
}

class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;
    final center = Offset(size.width / 2, size.height / 2);
    final angles = [0.0, 1.2, 2.4, 3.6, 4.8];
    for (var angle in angles) {
      canvas.drawLine(center, center + Offset.fromDirection(angle, 35), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// --- CITIZEN HOME ---

class CitizenHome extends StatefulWidget {
  const CitizenHome({super.key});

  @override
  State<CitizenHome> createState() => _CitizenHomeState();
}

class _CitizenHomeState extends State<CitizenHome> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.campaign_rounded, color: Color(0xFF1565C0), size: 32),
        ),
        title: const Text('SamparkSetu', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.translate_rounded)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(radius: 18, backgroundColor: Color(0xFFE3F2FD), child: Icon(Icons.person, color: Colors.blue)),
          ),
        ],
      ),
      body: IndexedStack(
        index: _tab,
        children: const [
          CitizenDashboard(),
          CommunityFeed(),
          MyReportsList(),
          HotspotMap(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), selectedIcon: Icon(Icons.groups), label: 'Community'),
          NavigationDestination(icon: Icon(Icons.assignment_outlined), selectedIcon: Icon(Icons.assignment), label: 'Reports'),
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'Map'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportIssueScreen())),
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Report Issue'),
      ),
    );
  }
}

class CitizenDashboard extends StatelessWidget {
  const CitizenDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Level Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF3F51B5), Color(0xFF1A237E)],
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Civic Warrior Level 4', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('1,250 Points earned this month', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                    child: const Icon(Icons.emoji_events, color: Colors.amber, size: 24),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Stack(
                children: [
                  Container(
                    height: 8,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                  ),
                  FractionallySizedBox(
                    widthFactor: 0.7,
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('250 pts to Level 5', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RewardMarketplaceScreen())),
                    child: const Text('Redeem Rewards >', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 13)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text('City Vitals', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        const Row(
          children: [
            VitalBox(val: '84%', label: 'Resolved', color: Colors.green),
            SizedBox(width: 12),
            VitalBox(val: '2.4h', label: 'Avg. SLA', color: Colors.blue),
            SizedBox(width: 12),
            VitalBox(val: '12k', label: 'Citizens', color: Colors.purple),
          ],
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Action Required', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            TextButton(onPressed: () {}, child: const Text('History', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        const SizedBox(height: 12),
        // Action Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.green.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green, size: 24),
                  SizedBox(width: 12),
                  Text('Pothole Fixed?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green)),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Help us verify the contractor\'s work to release payment.',
                style: TextStyle(color: Colors.black87, fontSize: 14),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.green,
                        side: const BorderSide(color: Colors.green),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Not Fixed'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CitizenVerificationScreen())),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text('Verify Now'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text('Active Trackers', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        // Tracker Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.blue.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: const Icon(Icons.history, color: Colors.blue, size: 20),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Waste Collection', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('Sector 12', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(20)),
                    child: const Text('Assigned', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: const LinearProgressIndicator(value: 0.15, minHeight: 6, backgroundColor: Color(0xFFF5F5F5), color: Colors.blue),
              ),
            ],
          ),
        ),
        const SizedBox(height: 100),
      ],
    );
  }
}

class VitalBox extends StatelessWidget {
  final String val, label;
  final Color color;
  const VitalBox({super.key, required this.val, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.1)),
        ),
        child: Column(
          children: [
            Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: color)),
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

// --- REPORT ISSUE SCREEN ---

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  bool _isProcessing = false;
  String? _detectedIssue;

  void _simulateAiDetection() {
    setState(() => _isProcessing = true);
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isProcessing = false;
        _detectedIssue = 'Pothole (Broken Infrastructure)';
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report New Issue')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('1. Visual Validation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: _simulateAiDetection,
              child: Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: _detectedIssue != null ? Colors.green : Colors.grey.shade300, width: 2),
                ),
                child: _isProcessing
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 16),
                            Text('Gemini Vision AI Analyzing...', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      )
                    : _detectedIssue != null
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.check_circle, color: Colors.green, size: 64),
                                const SizedBox(height: 8),
                                Text(_detectedIssue!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 18)),
                                const Text('Verified by AI', style: TextStyle(color: Colors.grey)),
                              ],
                            ),
                          )
                        : const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_photo_alternate_rounded, size: 64, color: Colors.grey),
                              SizedBox(height: 8),
                              Text('Capture or Upload Proof', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                            ],
                          ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('2. Geo-Tag Proof', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(16)),
              child: const Row(
                children: [
                  Icon(Icons.location_on, color: Colors.blue),
                  SizedBox(width: 16),
                  Expanded(child: Text('Shivaji Marg, New Delhi 110001\nLocked: 28.6139° N, 77.2090° E', style: TextStyle(fontSize: 12))),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('3. Issue Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Describe the issue or add a voice note...',
                prefixIcon: Icon(Icons.notes),
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Report submitted successfully! tracking ID: #SS982')));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('SUBMIT SECURE REPORT', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- COMMUNITY FEED ---

class CommunityFeed extends StatelessWidget {
  const CommunityFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Community Impact', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _buildFeedItem('Arpit K.', 'Reported a new pothole in Ward 4', 'Just now', false),
        _buildFeedItem('Rajesh S.', 'Fixed a leaking pipe in Ward 2', '2h ago', true),
        _buildFeedItem('Municipality', 'Successfully cleaned Central Park area', 'Yesterday', true),
      ],
    );
  }

  Widget _buildFeedItem(String user, String action, String time, bool isResolved) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(child: Text(user[0])),
            title: Text(user, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(time),
            trailing: isResolved ? const Icon(Icons.verified, color: Colors.green) : const Icon(Icons.access_time, color: Colors.blue),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(action),
          ),
          const Divider(height: 1),
          Row(
            children: [
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.thumb_up_outlined, size: 18), label: const Text('Support')),
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.share_outlined, size: 18), label: const Text('Share')),
            ],
          ),
        ],
      ),
    );
  }
}

// --- HOTSPOT MAP ---

class HotspotMap extends StatelessWidget {
  const HotspotMap({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade100,
      child: Stack(
        children: [
          const Center(child: Text('GIS Hotspot Intelligence Map', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
          _buildMarker(120, 140, Colors.red),
          _buildMarker(280, 200, Colors.orange),
          _buildMarker(420, 100, Colors.blue),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.blue),
                    const SizedBox(width: 12),
                    const Expanded(child: Text('3 new issues detected in your neighborhood via satellite analysis.', style: TextStyle(fontSize: 12))),
                    TextButton(onPressed: () {}, child: const Text('View')),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarker(double top, double left, Color color) {
    return Positioned(
      top: top,
      left: left,
      child: Icon(Icons.location_on, color: color, size: 40),
    );
  }
}

// --- OFFICIAL COMMAND CENTER ---

class OfficialHome extends StatelessWidget {
  const OfficialHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey.shade900,
        foregroundColor: Colors.white,
        title: const Text('Admin Command Center'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('SLA Compliance Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildAdminStat('Active', '42', Colors.blue),
              const SizedBox(width: 12),
              _buildAdminStat('Overdue', '05', Colors.red),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Priority Task Queue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _buildTaskTile(context, 'Pothole Repair Ward 4', 'Critical', Colors.red),
          _buildTaskTile(context, 'Streetlight Fix Zone 2', 'Pending', Colors.blue),
        ],
      ),
    );
  }

  Widget _buildAdminStat(String label, String val, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
        child: Column(children: [Text(val, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)), Text(label)]),
      ),
    );
  }

  Widget _buildTaskTile(BuildContext context, String title, String status, Color color) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerVerifyScreen())),
      ),
    );
  }
}

class WorkerVerifyScreen extends StatefulWidget {
  const WorkerVerifyScreen({super.key});

  @override
  State<WorkerVerifyScreen> createState() => _WorkerVerifyScreenState();
}

class _WorkerVerifyScreenState extends State<WorkerVerifyScreen> {
  bool _validating = false;
  bool _success = false;

  void _runValidation() {
    setState(() => _validating = true);
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _validating = false;
        _success = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Resolution')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text('Industrial protocol requires visual verification. Upload completion evidence for bit-stream comparison.', textAlign: TextAlign.center),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: _runValidation,
              child: Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(border: Border.all(color: Colors.blue, width: 2), borderRadius: BorderRadius.circular(24)),
                child: _validating
                    ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [CircularProgressIndicator(), SizedBox(height: 12), Text('AI Cross-Checking...')]))
                    : _success
                        ? const Center(child: Icon(Icons.verified_user_rounded, color: Colors.green, size: 80))
                        : const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.camera_enhance, size: 64, color: Colors.blue), Text('Capture Resolution Photo')]),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: _success ? () => Navigator.pop(context) : null,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: const Text('FINAL SUBMIT & CLOSE TASK'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CitizenVerificationScreen extends StatefulWidget {
  const CitizenVerificationScreen({super.key});

  @override
  State<CitizenVerificationScreen> createState() => _CitizenVerificationScreenState();
}

class _CitizenVerificationScreenState extends State<CitizenVerificationScreen> {
  bool _verifying = false;
  bool _verified = false;

  void _runVerify() {
    setState(() => _verifying = true);
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _verifying = false;
        _verified = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Citizen Verification')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text('Confirm the contractor\'s work to finalize resolution.', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: _runVerify,
              child: Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(border: Border.all(color: Colors.blue), borderRadius: BorderRadius.circular(24)),
                child: _verifying
                    ? const Center(child: CircularProgressIndicator())
                    : _verified
                        ? const Center(child: Icon(Icons.check_circle, color: Colors.green, size: 80))
                        : const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.camera_alt, size: 60, color: Colors.blue), Text('Take Confirmation Photo')]),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: _verified ? () => Navigator.pop(context) : null,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: const Text('FINALIZE VERIFICATION'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RewardMarketplaceScreen extends StatelessWidget {
  const RewardMarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rewards store')),
      body: const Center(child: Text('Redeem your points for utility discounts.')),
    );
  }
}

class MyReportsList extends StatelessWidget {
  const MyReportsList({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('History of your reported issues.'));
}
