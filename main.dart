import 'package:flutter/material.dart';

void main() => runApp(const YourAcademyApp());

const navy = Color(0xFF344C7C);
const muted = Color(0xFF7186AC);
const aqua = Color(0xFFEAF4FF);
const lavender = Color(0xFFF0EBFF);

class YourAcademyApp extends StatelessWidget {
  const YourAcademyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YOUR ACADEMY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7899CF)),
        scaffoldBackgroundColor: const Color(0xFFF3F8FF),
        fontFamily: 'Roboto',
      ),
      home: const AcademyShell(),
    );
  }
}

class AcademyShell extends StatefulWidget {
  const AcademyShell({super.key});
  @override
  State<AcademyShell> createState() => _AcademyShellState();
}

class _AcademyShellState extends State<AcademyShell> {
  int selected = 0;
  final pages = const [
    HomePage(), VideosPage(), McqPage(), TestsPage(), ResultsPage(),
    NotificationsPage(), AdminPage(),
  ];
  final labels = const ['Home','Videos','MCQs','Tests','Results','Alerts','Admin'];
  final icons = const [
    Icons.home_rounded, Icons.play_circle_fill_rounded, Icons.quiz_rounded,
    Icons.assignment_rounded, Icons.bar_chart_rounded, Icons.notifications_rounded,
    Icons.admin_panel_settings_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F8FF),
        title: const Text('YOUR ACADEMY',
          style: TextStyle(color: navy, fontWeight: FontWeight.w800, letterSpacing: 1)),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => setState(() => selected = 5),
            icon: const Icon(Icons.notifications_none_rounded, color: navy),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        child: KeyedSubtree(key: ValueKey(selected), child: pages[selected]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected > 4 ? 0 : selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.play_circle_outline), selectedIcon: Icon(Icons.play_circle), label: 'Videos'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'MCQs'),
          NavigationDestination(icon: Icon(Icons.assignment_outlined), selectedIcon: Icon(Icons.assignment), label: 'Tests'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: 'Results'),
        ],
      ),
      floatingActionButton: selected == 0
          ? FloatingActionButton.small(
              backgroundColor: const Color(0xFFDCEAFF),
              foregroundColor: navy,
              onPressed: () => setState(() => selected = 5),
              child: const Icon(Icons.notifications_active_outlined),
            )
          : null,
    );
  }
}

class PageWrap extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  const PageWrap({super.key, required this.title, required this.subtitle, required this.child});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
    children: [
      Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: navy)),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(color: muted)),
      const SizedBox(height: 18),
      child,
    ],
  );
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final Color color;
  const GlassCard({super.key, required this.child, this.color = Colors.white});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color.withOpacity(.82),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: Colors.white.withOpacity(.9), width: 1.2),
      boxShadow: [BoxShadow(color: const Color(0xFF91A9D0).withOpacity(.12), blurRadius: 18, offset: const Offset(0, 7))],
    ),
    child: child,
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => PageWrap(
    title: 'Welcome back!',
    subtitle: 'Learn • Practice • Succeed',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassCard(color: const Color(0xFFDDEBFF), child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('YOUR LEARNING JOURNEY', style: TextStyle(color: muted, fontSize: 11, letterSpacing: 1.1, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Learn something new today.', style: TextStyle(color: navy, fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text('Your classes, practice and results in one place.', style: TextStyle(color: muted)),
        ],
      )),
      const SizedBox(height: 18),
      const Text('Learning sections', style: TextStyle(color: navy, fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      const Wrap(spacing: 10, runSpacing: 10, children: [
        HomeTile('Video lectures', Icons.play_circle_fill, Color(0xFFE2EEFF)),
        HomeTile('MCQ practice', Icons.quiz, Color(0xFFEDE7FF)),
        HomeTile('Online tests', Icons.assignment, Color(0xFFDFF5F0)),
        HomeTile('My results', Icons.insights, Color(0xFFFFF0E1)),
      ]),
      const SizedBox(height: 18),
      const GlassCard(color: Color(0xFFF0EBFF), child: Row(children: [
        Icon(Icons.notifications_active_outlined, color: navy, size: 30),
        SizedBox(width: 12),
        Expanded(child: Text('Stay updated with new lectures, tests and academy announcements.',
          style: TextStyle(color: navy, fontWeight: FontWeight.w600))),
      ])),
    ]),
  );
}

class HomeTile extends StatelessWidget {
  final String title; final IconData icon; final Color color;
  const HomeTile(this.title, this.icon, this.color, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: (MediaQuery.of(context).size.width - 42) / 2,
    child: GlassCard(color: color, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: navy, size: 28), const SizedBox(height: 12),
      Text(title, style: const TextStyle(color: navy, fontWeight: FontWeight.bold)),
    ])),
  );
}

const subjects = ['Physics', 'Chemistry', 'Mathematics', 'Computer Science', 'Biology'];
const demoPlaylists = {
  'Physics': {
    'First Year Physics': {
      '01 • Measurements': ['Introduction to Physics', 'Physical Quantities', 'SI Units'],
      '02 • Vectors': ['Introduction to Vectors', 'Vector Addition'],
    },
    'Entry Test Physics': {'01 • Mechanics': ['Motion basics', 'Newton laws']},
  },
  'Chemistry': {
    'First Year Chemistry': {
      '01 • Basic Concepts': ['Introduction', 'Mole Concept'],
      '02 • Atomic Structure': ['Atomic Models', 'Electronic Configuration'],
    },
  },
  'Mathematics': {
    'First Year Mathematics': {
      '01 • Number Systems': ['Real Numbers', 'Complex Numbers'],
      '02 • Functions': ['Introduction to Functions', 'Domain and Range'],
    },
  },
  'Computer Science': {
    'Computer Science Basics': {
      '01 • Introduction': ['What is Computer Science?', 'Computer Components'],
      '02 • Programming': ['Algorithms', 'Introduction to Coding'],
    },
  },
  'Biology': {
    'First Year Biology': {
      '01 • Cell Biology': ['Introduction to Cells', 'Cell Organelles'],
      '02 • Biological Molecules': ['Carbohydrates', 'Proteins'],
    },
  },
};

class VideosPage extends StatefulWidget {
  const VideosPage({super.key});
  @override
  State<VideosPage> createState() => _VideosPageState();
}
class _VideosPageState extends State<VideosPage> {
  String subject = 'Physics';
  String? playlist;
  String? chapter;
  @override
  Widget build(BuildContext context) {
    final lists = demoPlaylists[subject]!;
    return PageWrap(title: 'Video lectures', subtitle: 'Choose a subject, playlist and chapter.',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: 8, runSpacing: 8, children: subjects.map((s) => ChoiceChip(
          label: Text(s), selected: subject == s,
          onSelected: (_) => setState(() { subject = s; playlist = null; chapter = null; }),
        )).toList()),
        const SizedBox(height: 18),
        const Text('Playlists', style: TextStyle(color: navy, fontWeight: FontWeight.bold, fontSize: 18)),
        ...lists.entries.map((entry) => Card(
          color: Colors.white.withOpacity(.9), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ExpansionTile(
            leading: const Icon(Icons.queue_play_next_rounded, color: navy),
            title: Text(entry.key, style: const TextStyle(color: navy, fontWeight: FontWeight.w600)),
            subtitle: Text('${entry.value.length} chapters', style: const TextStyle(color: muted)),
            onExpansionChanged: (open) { if (open) setState(() { playlist = entry.key; chapter = null; }); },
            children: entry.value.entries.map((ch) => ExpansionTile(
              leading: const Icon(Icons.folder_open_rounded, color: Color(0xFF7899CF)),
              title: Text(ch.key, style: const TextStyle(color: navy)),
              subtitle: Text('${ch.value.length} videos', style: const TextStyle(color: muted)),
              onExpansionChanged: (open) { if (open) setState(() => chapter = ch.key); },
              children: ch.value.map((v) => ListTile(
                leading: const Icon(Icons.play_circle_outline, color: Color(0xFF7899CF)),
                title: Text(v, style: const TextStyle(color: navy)),
                trailing: const Icon(Icons.lock_outline, color: muted, size: 18),
                subtitle: const Text('Demo item • Admin must publish video access'),
              )).toList(),
            )).toList(),
          ),
        )),
        const SizedBox(height: 8),
        const Text('Video access is controlled by the academy admin.', style: TextStyle(color: muted, fontSize: 12)),
      ]),
    );
  }
}

class McqPage extends StatefulWidget {
  const McqPage({super.key});
  @override
  State<McqPage> createState() => _McqPageState();
}
class _McqPageState extends State<McqPage> {
  String? answer; bool checked = false;
  final options = ['Newton’s First Law', 'Newton’s Second Law', 'Newton’s Third Law', 'Law of Gravitation'];
  @override
  Widget build(BuildContext context) => PageWrap(title: 'MCQ practice', subtitle: 'Sample question • Physics',
    child: GlassCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Which law explains that an object remains at rest or in uniform motion unless acted on by a net external force?',
        style: TextStyle(color: navy, fontWeight: FontWeight.w600, fontSize: 16)),
      const SizedBox(height: 12),
      ...options.map((o) => RadioListTile<String>(
        contentPadding: EdgeInsets.zero, dense: true, activeColor: const Color(0xFF6688C2),
        title: Text(o, style: const TextStyle(color: navy)), value: o, groupValue: answer,
        onChanged: (v) => setState(() { answer = v; checked = false; }),
      )),
      const SizedBox(height: 8),
      FilledButton(onPressed: answer == null ? null : () => setState(() => checked = true), child: const Text('Check answer')),
      if (checked) Padding(padding: const EdgeInsets.only(top: 10),
        child: Text(answer == options[0] ? 'Correct! Well done.' : 'Correct answer: ${options[0]}',
          style: TextStyle(color: answer == options[0] ? Colors.green : Colors.deepOrange, fontWeight: FontWeight.bold))),
    ])),
  );
}

class TestsPage extends StatelessWidget {
  const TestsPage({super.key});
  @override
  Widget build(BuildContext context) => PageWrap(title: 'Online tests', subtitle: 'Published tests will appear here.',
    child: Column(children: const [
      TestCard('Physics • Chapter 1', '10 MCQs • 15 minutes'),
      TestCard('Mathematics • Chapter 1', '20 MCQs • 30 minutes'),
      TestCard('Chemistry • Chapter 1', '15 MCQs • 20 minutes'),
      SizedBox(height: 10),
      Text('These are sample test cards. Real timed tests and submission will be connected to the backend.', style: TextStyle(color: muted)),
    ]),
  );
}
class TestCard extends StatelessWidget {
  final String title, details;
  const TestCard(this.title, this.details, {super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 10),
    child: GlassCard(color: const Color(0xFFEAF1FF), child: Row(children: [
      const Icon(Icons.assignment_turned_in_outlined, color: navy, size: 30),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: navy, fontWeight: FontWeight.bold)),
        Text(details, style: const TextStyle(color: muted, fontSize: 12)),
      ])),
      const Chip(label: Text('Draft')),
    ])),
  );
}

class ResultsPage extends StatelessWidget {
  const ResultsPage({super.key});
  @override
  Widget build(BuildContext context) => PageWrap(title: 'My results', subtitle: 'Your performance and test history.',
    child: const GlassCard(color: Color(0xFFEAF1FF), child: Column(children: [
      Icon(Icons.bar_chart_rounded, size: 48, color: Color(0xFF7899CF)),
      SizedBox(height: 10),
      Text('No results yet', style: TextStyle(color: navy, fontSize: 19, fontWeight: FontWeight.bold)),
      SizedBox(height: 5),
      Text('Your marks, percentage and test history will appear here after you complete a published test.',
        textAlign: TextAlign.center, style: TextStyle(color: muted)),
    ])),
  );
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});
  @override
  Widget build(BuildContext context) => PageWrap(title: 'Notifications', subtitle: 'Academy updates and reminders.',
    child: Column(children: const [
      NoticeTile(Icons.play_circle_outline, 'New lecture published', 'A new video will appear here when your teacher publishes it.', Color(0xFFEAF1FF)),
      NoticeTile(Icons.assignment_outlined, 'New test announcement', 'Your upcoming tests and deadlines will appear here.', Color(0xFFEDE7FF)),
      NoticeTile(Icons.campaign_outlined, 'Academy announcement', 'Important notices from your academy.', Color(0xFFDFF5F0)),
      NoticeTile(Icons.lock_clock_outlined, 'Access reminder', 'Your access and expiry reminders will appear here.', Color(0xFFFFF0E1)),
    ]),
  );
}
class NoticeTile extends StatelessWidget {
  final IconData icon; final String title, body; final Color color;
  const NoticeTile(this.icon, this.title, this.body, this.color, {super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 10),
    child: GlassCard(color: color, child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: navy, size: 26), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: navy, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4), Text(body, style: const TextStyle(color: muted, fontSize: 12)),
      ])),
    ])),
  );
}

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});
  @override
  Widget build(BuildContext context) => PageWrap(title: 'Admin panel', subtitle: 'Management controls • UI preview only',
    child: Column(children: const [
      AdminTile(Icons.people_alt_outlined, 'Students', 'Approve, suspend and manage accounts'),
      AdminTile(Icons.lock_clock_outlined, 'Access & expiry', 'Grant access for a selected time period'),
      AdminTile(Icons.video_library_outlined, 'Content manager', 'Create subjects, playlists, chapters and videos'),
      AdminTile(Icons.quiz_outlined, 'Tests & MCQs', 'Create questions, tests and answer keys'),
      AdminTile(Icons.notifications_active_outlined, 'Send notifications', 'Publish announcements to students'),
      AdminTile(Icons.analytics_outlined, 'Results', 'Review student scores and reports'),
      SizedBox(height: 12),
      Text('Admin actions require secure sign-in and a connected backend before production use.',
        style: TextStyle(color: muted, fontSize: 12)),
    ]),
  );
}
class AdminTile extends StatelessWidget {
  final IconData icon; final String title, subtitle;
  const AdminTile(this.icon, this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 9),
    child: GlassCard(child: Row(children: [
      Icon(icon, color: const Color(0xFF6688C2)), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: navy, fontWeight: FontWeight.bold)),
        Text(subtitle, style: const TextStyle(color: muted, fontSize: 12)),
      ])),
      const Icon(Icons.chevron_right, color: muted),
    ])),
  );
}
