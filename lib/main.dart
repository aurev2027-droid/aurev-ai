import 'package:flutter/material.dart';

void main() => runApp(const AurevApp());

class AurevApp extends StatelessWidget {
  const AurevApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'AUREV AI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF07110E),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF39D6A0),
            brightness: Brightness.dark,
            surface: const Color(0xFF101C18),
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const AurevShell(),
      );
}

class AurevShell extends StatefulWidget {
  const AurevShell({super.key});
  @override
  State<AurevShell> createState() => _AurevShellState();
}

class _AurevShellState extends State<AurevShell> {
  int index = 0;
  final pages = const [HomePage(), AssistantPage(), ConnectionsPage(), AutomationsPage(), SettingsPage()];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: pages[index]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (value) => setState(() => index = value),
          backgroundColor: const Color(0xFF0D1914),
          indicatorColor: const Color(0xFF174A38),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'Assistant'),
            NavigationDestination(icon: Icon(Icons.hub_rounded), label: 'Apps'),
            NavigationDestination(icon: Icon(Icons.bolt_rounded), label: 'Automate'),
            NavigationDestination(icon: Icon(Icons.tune_rounded), label: 'Settings'),
          ],
        ),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [
        Row(children: [const Icon(Icons.blur_on_rounded, color: Color(0xFF55E2AE), size: 30), const SizedBox(width: 9), const Text('AUREV', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: 2)), const Spacer(), IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded))]),
        const SizedBox(height: 22),
        const Text('Good evening.', style: TextStyle(color: Color(0xFF9DB2A8), fontSize: 15)),
        const Text('Your day, in sync.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w700)),
        const SizedBox(height: 20),
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF164B38), Color(0xFF10251D)]), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFF2A7356))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Row(children: [Icon(Icons.auto_awesome, color: Color(0xFF75F0BF)), SizedBox(width: 8), Text('YOUR PERSONAL AI', style: TextStyle(letterSpacing: 1.4, fontWeight: FontWeight.w700, color: Color(0xFFB8F5D9)))]), const SizedBox(height: 18), const Text('What can I take care of?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)), const SizedBox(height: 8), const Text('Ask, plan, create or automate — you stay in control.', style: TextStyle(color: Color(0xFFC2D8CC))), const SizedBox(height: 18), FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.mic_none_rounded), label: const Text('Talk to AUREV'), style: FilledButton.styleFrom(backgroundColor: const Color(0xFF65E8B5), foregroundColor: const Color(0xFF082016), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14)))])),
        const SizedBox(height: 24),
        const _SectionTitle('Today at a glance'),
        const SizedBox(height: 12),
        const Row(children: [Expanded(child: _MetricCard(icon: Icons.mail_outline, title: 'Inbox', value: 'Connect Gmail', subtitle: 'Not connected')), SizedBox(width: 10), Expanded(child: _MetricCard(icon: Icons.calendar_month_outlined, title: 'Meetings', value: 'Connect Calendar', subtitle: 'Not connected'))]),
        const SizedBox(height: 24),
        const _SectionTitle('Quick actions'),
        const SizedBox(height: 12),
        const _ActionTile(icon: Icons.edit_note_rounded, title: 'Draft a social post', subtitle: 'Create a caption and creative brief'),
        const _ActionTile(icon: Icons.task_alt_rounded, title: 'Plan my day', subtitle: 'Turn priorities into a clear plan'),
        const _ActionTile(icon: Icons.alarm_add_rounded, title: 'Create a reminder', subtitle: 'Set a personal reminder'),
        const SizedBox(height: 12),
        const Text('MVP preview · Connect services to activate live data', style: TextStyle(color: Color(0xFF789187), fontSize: 12)),
      ]);
}

class AssistantPage extends StatelessWidget { const AssistantPage({super.key}); @override Widget build(BuildContext context) => const _PlaceholderPage(icon: Icons.auto_awesome, title: 'Your AI assistant', subtitle: 'Text and voice commands, task planning, and permission-aware actions will live here.'); }
class ConnectionsPage extends StatelessWidget { const ConnectionsPage({super.key}); @override Widget build(BuildContext context) => const _PlaceholderPage(icon: Icons.hub_rounded, title: 'App connections', subtitle: 'Connect providers securely with OAuth. Each provider will show its own permissions and connection status.'); }
class AutomationsPage extends StatelessWidget { const AutomationsPage({super.key}); @override Widget build(BuildContext context) => const _PlaceholderPage(icon: Icons.bolt_rounded, title: 'Automation studio', subtitle: 'Build, pause, edit, and review scheduled workflows with an activity history.'); }
class SettingsPage extends StatelessWidget { const SettingsPage({super.key}); @override Widget build(BuildContext context) => const _PlaceholderPage(icon: Icons.shield_outlined, title: 'Privacy & security', subtitle: 'Manage permissions, revoke connections, and review actions that need your approval.'); }

class _PlaceholderPage extends StatelessWidget { final IconData icon; final String title; final String subtitle; const _PlaceholderPage({required this.icon, required this.title, required this.subtitle}); @override Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 54, color: const Color(0xFF62DFAF)), const SizedBox(height: 18), Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w700)), const SizedBox(height: 10), Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF9BB0A5), height: 1.5))]))); }
class _SectionTitle extends StatelessWidget { final String title; const _SectionTitle(this.title); @override Widget build(BuildContext context) => Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)); }
class _MetricCard extends StatelessWidget { final IconData icon; final String title, value, subtitle; const _MetricCard({required this.icon, required this.title, required this.value, required this.subtitle}); @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: const Color(0xFF101C18), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF20372D))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: const Color(0xFF65DDAE)), const SizedBox(height: 12), Text(title, style: const TextStyle(color: Color(0xFFA9BDB2))), const SizedBox(height: 5), Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)), const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Color(0xFF789187), fontSize: 11))])); } }
class _ActionTile extends StatelessWidget { final IconData icon; final String title, subtitle; const _ActionTile({required this.icon, required this.title, required this.subtitle}); @override Widget build(BuildContext context) => ListTile(contentPadding: const EdgeInsets.symmetric(vertical: 4), leading: Container(width: 44, height: 44, decoration: BoxDecoration(color: const Color(0xFF153729), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: const Color(0xFF69E0B0))), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text(subtitle, style: const TextStyle(color: Color(0xFF8EA398), fontSize: 12)), trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF769084))); }
