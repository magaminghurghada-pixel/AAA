import 'package:flutter/material.dart';

void main() => runApp(const NaseebApp());

const Color ink = Color(0xFF24152F);
const Color pink = Color(0xFFFF3F9B);
const Color purple = Color(0xFF8B45FF);
const Color cyan = Color(0xFF36DDF2);
const Color pale = Color(0xFFFFF6FB);

class NaseebApp extends StatelessWidget {
  const NaseebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Naseeb',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pale,
        colorScheme: ColorScheme.fromSeed(seedColor: pink, brightness: Brightness.light),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  final pages = const [DiscoverPage(), LikesPage(), MessagesPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[selected]),
      bottomNavigationBar: NavigationBar(
        height: 70,
        backgroundColor: Colors.white,
        indicatorColor: pink.withOpacity(.13),
        selectedIndex: selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore, color: pink), label: 'اكتشف'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite, color: pink), label: 'الإعجابات'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble, color: pink), label: 'الرسائل'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: pink), label: 'حسابي'),
        ],
      ),
    );
  }
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            child: Row(
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(colors: [pink, purple]),
                    boxShadow: [BoxShadow(color: pink.withOpacity(.35), blurRadius: 18)],
                  ),
                  child: const Icon(Icons.favorite, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('نسيب', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: ink)),
                  Text('خطوتك الأولى نحو شريك الحياة', style: TextStyle(fontSize: 12, color: Colors.black54)),
                ])),
                IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: ink)),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFFFFD6EB), Color(0xFFE9D8FF), Color(0xFFD9FAFF)]),
              boxShadow: [BoxShadow(color: purple.withOpacity(.12), blurRadius: 22, offset: const Offset(0, 8))],
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('ابدأ حكاية جديدة ✨', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink)),
              SizedBox(height: 6),
              Text('تعرّف على أشخاص يشاركونك نفس القيم والطموحات.', style: TextStyle(color: ink, height: 1.5)),
              SizedBox(height: 14),
              Row(children: [
                Icon(Icons.shield_moon_outlined, color: purple, size: 18),
                SizedBox(width: 6),
                Text('خصوصيتك وأمانك أولويتنا', style: TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 12)),
              ]),
            ]),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              const Expanded(child: Text('اقتراحات مناسبة لك', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: ink))),
              TextButton(onPressed: () {}, child: const Text('عرض الكل')),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 22),
          sliver: SliverList(delegate: SliverChildListDelegate([
            const MatchCard(name: 'سارة', age: '27 سنة', city: 'القاهرة', about: 'أحب القراءة والسفر والهدوء، وأبحث عن علاقة جادة قائمة على الاحترام.', color: Color(0xFFFFC4DE), icon: Icons.person_rounded, score: '98%'),
            const MatchCard(name: 'مريم', age: '25 سنة', city: 'الإسكندرية', about: 'أهتم بالعائلة والتطوير الذاتي وأحب اكتشاف أماكن جديدة.', color: Color(0xFFDCCBFF), icon: Icons.face_3_rounded, score: '94%'),
            const MatchCard(name: 'نور', age: '29 سنة', city: 'الغردقة', about: 'شخصية اجتماعية وأقدّر الصراحة والتفاهم والاستقرار.', color: Color(0xFFC6F5FA), icon: Icons.face_rounded, score: '91%'),
          ])),
        ),
      ],
    );
  }
}

class MatchCard extends StatelessWidget {
  final String name, age, city, about, score;
  final Color color;
  final IconData icon;
  const MatchCard({super.key, required this.name, required this.age, required this.city, required this.about, required this.color, required this.icon, required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: purple.withOpacity(.08), blurRadius: 20, offset: const Offset(0, 7))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Stack(children: [
          Container(
            height: 158, width: double.infinity,
            decoration: BoxDecoration(borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), gradient: LinearGradient(colors: [color, Colors.white])),
            child: Icon(icon, size: 105, color: Colors.white.withOpacity(.9)),
          ),
          Positioned(top: 12, right: 12, child: Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.9), borderRadius: BorderRadius.circular(30)), child: Text('توافق $score', style: const TextStyle(color: purple, fontWeight: FontWeight.w800, fontSize: 12)))),
          Positioned(top: 8, left: 8, child: IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border, color: Colors.white, size: 28))),
        ]),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 13, 16, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: ink)), const SizedBox(width: 8), Text(age, style: const TextStyle(color: Colors.black54)), const Spacer(), const Icon(Icons.location_on_outlined, size: 16, color: pink), Text(city, style: const TextStyle(color: Colors.black54, fontSize: 12))]),
            const SizedBox(height: 7),
            Text(about, style: const TextStyle(color: Colors.black54, height: 1.5)),
            const SizedBox(height: 13),
            Row(children: [
              Expanded(child: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.favorite, size: 17), label: const Text('إعجاب'), style: FilledButton.styleFrom(backgroundColor: pink, foregroundColor: Colors.white))),
              const SizedBox(width: 10),
              Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.person_outline, size: 17), label: const Text('الملف الشخصي'), style: OutlinedButton.styleFrom(foregroundColor: purple, side: const BorderSide(color: purple)))),
            ]),
          ]),
        ),
      ]),
    );
  }
}

class LikesPage extends StatelessWidget {
  const LikesPage({super.key});
  @override
  Widget build(BuildContext context) => const EmptyPage(icon: Icons.favorite_border, title: 'الإعجابات', subtitle: 'هنا ستجد الأشخاص الذين أُعجبت بهم أو أبدوا إعجابهم بك.');
}
class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});
  @override
  Widget build(BuildContext context) => const EmptyPage(icon: Icons.forum_outlined, title: 'الرسائل', subtitle: 'ابدأ محادثة بعد وجود قبول متبادل.');
}
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => const EmptyPage(icon: Icons.account_circle_outlined, title: 'ملفي الشخصي', subtitle: 'أكمل بياناتك واهتماماتك لتظهر اقتراحات أكثر ملاءمة.');
}

class EmptyPage extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const EmptyPage({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 100, height: 100, decoration: BoxDecoration(shape: BoxShape.circle, color: pink.withOpacity(.10), boxShadow: [BoxShadow(color: cyan.withOpacity(.18), blurRadius: 30)]), child: Icon(icon, size: 48, color: pink)),
        const SizedBox(height: 18),
        Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: ink)),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, height: 1.6)),
      ]),
    ),
  );
}
