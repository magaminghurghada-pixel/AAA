import 'package:flutter/material.dart';

void main() => runApp(const NaseebApp());

const Color ink = Color(0xFF24152F);
const Color pink = Color(0xFFFF3F9B);
const Color purple = Color(0xFF8B45FF);
const Color cyan = Color(0xFF36DDF2);
const Color pale = Color(0xFFFFF6FB);

const List<String> governorates = [
  'القاهرة', 'الجيزة', 'الإسكندرية', 'الدقهلية', 'البحر الأحمر',
  'البحيرة', 'الفيوم', 'الغربية', 'الإسماعيلية', 'المنوفية',
  'المنيا', 'القليوبية', 'الوادي الجديد', 'السويس', 'أسوان',
  'أسيوط', 'بني سويف', 'بورسعيد', 'دمياط', 'جنوب سيناء',
  'كفر الشيخ', 'مطروح', 'الأقصر', 'قنا', 'شمال سيناء', 'سوهاج',
  'الشرقية'
];

class NaseebApp extends StatelessWidget {
  const NaseebApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Naseeb',
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: pale,
      colorScheme: ColorScheme.fromSeed(seedColor: pink),
      fontFamily: 'Roboto',
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: const Color(0xFFFFF8FC),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: pink.withOpacity(.18))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: pink.withOpacity(.18))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: purple, width: 1.5)),
      ),
    ),
    home: const Directionality(textDirection: TextDirection.rtl, child: HomeScreen()),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  late final pages = [const DiscoverPage(), const LikesPage(), const MessagesPage(), ProfilePage(onSettings: () => setState(() => selected = 4)), const SettingsPage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: pages[selected]),
    bottomNavigationBar: NavigationBar(
      height: 70, backgroundColor: Colors.white, indicatorColor: pink.withOpacity(.13),
      selectedIndex: selected == 4 ? 3 : selected,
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

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});
  @override
  Widget build(BuildContext context) => CustomScrollView(slivers: [
    SliverToBoxAdapter(child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      child: Row(children: [
        Container(width: 48, height: 48, decoration: BoxDecoration(shape: BoxShape.circle, gradient: const LinearGradient(colors: [pink, purple]), boxShadow: [BoxShadow(color: pink.withOpacity(.35), blurRadius: 18)]), child: const Icon(Icons.favorite, color: Colors.white)),
        const SizedBox(width: 12),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('نسيب', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: ink)),
          Text('خطوتك الأولى نحو شريك الحياة', style: TextStyle(fontSize: 12, color: Colors.black54)),
        ])),
        IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PartnerSearchPage())), icon: const Icon(Icons.search, color: pink)),
        IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())), icon: const Icon(Icons.settings_outlined, color: ink)),
      ]),
    )),
    SliverToBoxAdapter(child: Container(
      margin: const EdgeInsets.fromLTRB(18, 14, 18, 18), padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFFFFD6EB), Color(0xFFE9D8FF), Color(0xFFD9FAFF)]), boxShadow: [BoxShadow(color: purple.withOpacity(.12), blurRadius: 22, offset: const Offset(0, 8))]),
      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('ابدأ حكاية جديدة ✨', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink)),
        SizedBox(height: 6), Text('تعرّف على أشخاص يشاركونك نفس القيم والطموحات.', style: TextStyle(color: ink, height: 1.5)),
        SizedBox(height: 14), Row(children: [Icon(Icons.shield_moon_outlined, color: purple, size: 18), SizedBox(width: 6), Text('خصوصيتك وأمانك أولويتنا', style: TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 12))]),
      ]),
    )),
    const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text('اقتراحات مناسبة لك', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: ink)))),
    SliverPadding(padding: const EdgeInsets.fromLTRB(18, 12, 18, 22), sliver: SliverList(delegate: SliverChildListDelegate(const [
      MatchCard(name: 'سارة', age: '27 سنة', city: 'القاهرة', about: 'أحب القراءة والسفر والهدوء، وأبحث عن علاقة جادة قائمة على الاحترام.', color: Color(0xFFFFC4DE), icon: Icons.person_rounded, score: '98%'),
      MatchCard(name: 'مريم', age: '25 سنة', city: 'الإسكندرية', about: 'أهتم بالعائلة والتطوير الذاتي وأحب اكتشاف أماكن جديدة.', color: Color(0xFFDCCBFF), icon: Icons.face_3_rounded, score: '94%'),
      MatchCard(name: 'نور', age: '29 سنة', city: 'الغردقة', about: 'شخصية اجتماعية وأقدّر الصراحة والتفاهم والاستقرار.', color: Color(0xFFC6F5FA), icon: Icons.face_rounded, score: '91%'),
    ]))),
  ]);
}

class MatchCard extends StatelessWidget {
  final String name, age, city, about, score;
  final Color color; final IconData icon;
  const MatchCard({super.key, required this.name, required this.age, required this.city, required this.about, required this.color, required this.icon, required this.score});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: purple.withOpacity(.08), blurRadius: 20, offset: const Offset(0, 7))]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Stack(children: [
        Container(height: 158, width: double.infinity, decoration: BoxDecoration(borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), gradient: LinearGradient(colors: [color, Colors.white])), child: Icon(icon, size: 105, color: Colors.white.withOpacity(.9))),
        Positioned(top: 12, right: 12, child: Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.9), borderRadius: BorderRadius.circular(30)), child: Text('توافق $score', style: const TextStyle(color: purple, fontWeight: FontWeight.w800, fontSize: 12)))),
        Positioned(top: 8, left: 8, child: IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border, color: Colors.white, size: 28))),
      ]),
      Padding(padding: const EdgeInsets.fromLTRB(16, 13, 16, 16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: ink)), const SizedBox(width: 8), Text(age, style: const TextStyle(color: Colors.black54)), const Spacer(), const Icon(Icons.location_on_outlined, size: 16, color: pink), Text(city, style: const TextStyle(color: Colors.black54, fontSize: 12))]),
        const SizedBox(height: 7), Text(about, style: const TextStyle(color: Colors.black54, height: 1.5)),
        const SizedBox(height: 13), Row(children: [
          Expanded(child: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.favorite, size: 17), label: const Text('إعجاب'), style: FilledButton.styleFrom(backgroundColor: pink, foregroundColor: Colors.white))),
          const SizedBox(width: 10), Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.person_outline, size: 17), label: const Text('الملف الشخصي'), style: OutlinedButton.styleFrom(foregroundColor: purple, side: const BorderSide(color: purple)))),
        ]),
      ])),
    ]),
  );
}

class ProfilePage extends StatefulWidget {
  final VoidCallback? onSettings;
  const ProfilePage({super.key, this.onSettings});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  final name = TextEditingController();
  final age = TextEditingController();
  final about = TextEditingController();
  final job = TextEditingController();
  final education = TextEditingController();
  final interests = TextEditingController();
  final idealAge = TextEditingController();
  final idealDetails = TextEditingController();
  String? governorate;
  String? idealGovernorate;
  String? gender;
  String? maritalStatus;
  bool acceptsPolygamy = false;
  @override
  void dispose() {
    name.dispose(); age.dispose(); about.dispose(); job.dispose(); education.dispose(); interests.dispose(); idealAge.dispose(); idealDetails.dispose();
    super.dispose();
  }
  Widget field(String label, TextEditingController c, {int lines = 1, String? hint}) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(controller: c, maxLines: lines, decoration: InputDecoration(labelText: label, hintText: hint)),
  );
  Widget governorateField(String label, String? value, ValueChanged<String?> onChanged) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: DropdownButtonFormField<String>(
      value: value, isExpanded: true, decoration: InputDecoration(labelText: label, prefixIcon: const Icon(Icons.location_on_outlined)),
      items: governorates.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
      onChanged: onChanged,
    ),
  );
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Row(children: [
      const Expanded(child: Text('ملفي الشخصي', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: ink))),
      IconButton(onPressed: widget.onSettings ?? () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())), icon: const Icon(Icons.settings_outlined, color: purple)),
    ]),
    Center(child: Container(width: 88, height: 88, decoration: BoxDecoration(shape: BoxShape.circle, gradient: const LinearGradient(colors: [pink, purple]), boxShadow: [BoxShadow(color: pink.withOpacity(.25), blurRadius: 20)]), child: const Icon(Icons.person, color: Colors.white, size: 48))),
    const SizedBox(height: 18),
    section('البيانات الأساسية', Icons.person_outline, [
      field('الاسم', name), field('العمر', age, hint: 'مثال: 28'),
      DropdownButtonFormField<String>(value: gender, decoration: const InputDecoration(labelText: 'النوع'), items: const [DropdownMenuItem(value: 'رجل', child: Text('رجل')), DropdownMenuItem(value: 'امرأة', child: Text('امرأة'))], onChanged: (v) => setState(() => gender = v)),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(value: maritalStatus, decoration: const InputDecoration(labelText: 'الحالة الاجتماعية'), items: const [DropdownMenuItem(value: 'أعزب', child: Text('أعزب')), DropdownMenuItem(value: 'آنسة', child: Text('آنسة')), DropdownMenuItem(value: 'منفصل', child: Text('منفصل')), DropdownMenuItem(value: 'منفصلة', child: Text('منفصلة')), DropdownMenuItem(value: 'أرمل', child: Text('أرمل')), DropdownMenuItem(value: 'أرملة', child: Text('أرملة')), DropdownMenuItem(value: 'متزوج', child: Text('متزوج'))], onChanged: (v) => setState(() => maritalStatus = v)),
      if (gender == 'رجل' && maritalStatus == 'متزوج') CheckboxListTile(contentPadding: EdgeInsets.zero, value: acceptsPolygamy, activeColor: pink, title: const Text('أبحث عن زواج ثانٍ / التعدد'), onChanged: (v) => setState(() => acceptsPolygamy = v ?? false)),
      governorateField('المحافظة', governorate, (v) => setState(() => governorate = v)),
      field('العمل / الوظيفة', job), field('المؤهل الدراسي', education),
    ]),
    section('عني', Icons.auto_awesome_outlined, [
      field('نبذة عني', about, lines: 3, hint: 'اكتب نبذة مختصرة عن شخصيتك وقيمك...'),
      field('الهوايات والاهتمامات', interests, lines: 2, hint: 'مثال: القراءة، الرياضة، السفر...'),
    ]),
    section('عن الشريك المثالي', Icons.favorite_border, [
      field('السن المناسب', idealAge, hint: 'مثال: من 25 إلى 32 سنة'),
      governorateField('المحافظة المفضلة للشريك (اختياري)', idealGovernorate, (v) => setState(() => idealGovernorate = v)),
      field('مواصفات الشريك المثالي', idealDetails, lines: 3, hint: 'الصفات والقيم والاهتمامات التي تبحث عنها...'),
    ]),
    FilledButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم حفظ البيانات محلياً في هذه الواجهة التجريبية فقط.'))), icon: const Icon(Icons.save_outlined), label: const Text('حفظ البيانات'), style: FilledButton.styleFrom(backgroundColor: pink, padding: const EdgeInsets.all(15))),
    const SizedBox(height: 20),
  ]);
  Widget section(String title, IconData icon, List<Widget> children) => Container(
    margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: purple.withOpacity(.07), blurRadius: 18)]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Icon(icon, color: pink), const SizedBox(width: 8), Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: ink))]),
      const SizedBox(height: 15), ...children,
    ]),
  );
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}
class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;
  bool showGovernorate = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الإعدادات', style: TextStyle(fontWeight: FontWeight.w900, color: ink)), backgroundColor: pale),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      settingTile(Icons.edit_outlined, 'تعديل البيانات الشخصية', 'الاسم والعمر والعمل والمحافظة', () => Navigator.pop(context)),
      settingTile(Icons.favorite_outline, 'تفضيلات الشريك المثالي', 'تحديد المواصفات والمحافظة المناسبة', () => Navigator.pop(context)),
      settingTile(Icons.image_outlined, 'الصورة الشخصية', 'إضافة أو تغيير الصورة لاحقاً', () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('رفع الصور غير مفعّل في النسخة التجريبية.')))),
      SwitchListTile(value: notifications, activeColor: pink, secondary: const Icon(Icons.notifications_outlined, color: purple), title: const Text('الإشعارات'), subtitle: const Text('تشغيل أو إيقاف التنبيهات'), onChanged: (v) => setState(() => notifications = v)),
      SwitchListTile(value: showGovernorate, activeColor: pink, secondary: const Icon(Icons.location_on_outlined, color: purple), title: const Text('إظهار المحافظة'), subtitle: const Text('السماح بعرض المحافظة في ملفك'), onChanged: (v) => setState(() => showGovernorate = v)),
      settingTile(Icons.lock_outline, 'الخصوصية والأمان', 'إعدادات الخصوصية والحماية', () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('إعدادات الخصوصية التفصيلية ستضاف لاحقاً.')))),
      settingTile(Icons.logout, 'تسجيل الخروج', 'هذه الخاصية تحتاج إلى نظام حسابات', () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تسجيل الدخول غير مربوط في النسخة التجريبية.')))),
      settingTile(Icons.delete_outline, 'حذف الحساب', 'غير متاح قبل ربط نظام الحسابات', () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('حذف الحساب غير متاح دون قاعدة بيانات.')))),
      const Padding(padding: EdgeInsets.all(16), child: Text('نسخة تجريبية بدون قاعدة بيانات أو تسجيل دخول؛ الإعدادات والبيانات لا تُحفظ بعد إغلاق التطبيق.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54))),
    ]),
  );
  Widget settingTile(IconData icon, String title, String subtitle, VoidCallback onTap) => Card(
    color: Colors.white, elevation: 0, margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: ListTile(leading: Icon(icon, color: pink), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_left), onTap: onTap),
  );
}

class PartnerSearchPage extends StatefulWidget {
  const PartnerSearchPage({super.key});
  @override
  State<PartnerSearchPage> createState() => _PartnerSearchPageState();
}
class _PartnerSearchPageState extends State<PartnerSearchPage> {
  String? status;
  String? city;
  String? gender;
  bool polygamy = false;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('البحث عن الشريك', style: TextStyle(color: ink, fontWeight: FontWeight.w900)), backgroundColor: pale),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('ابحث بالمواصفات المناسبة لك', style: TextStyle(color: ink, fontSize: 20, fontWeight: FontWeight.w900)),
      const SizedBox(height: 16),
      DropdownButtonFormField<String>(value: gender, decoration: const InputDecoration(labelText: 'ابحث عن'), items: const [DropdownMenuItem(value: 'رجل', child: Text('رجل')), DropdownMenuItem(value: 'امرأة', child: Text('امرأة'))], onChanged: (v) => setState(() => gender = v)),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(value: status, decoration: const InputDecoration(labelText: 'الحالة الاجتماعية'), items: const [DropdownMenuItem(value: 'أعزب / آنسة', child: Text('أعزب / آنسة')), DropdownMenuItem(value: 'منفصل / منفصلة', child: Text('منفصل / منفصلة')), DropdownMenuItem(value: 'أرمل / أرملة', child: Text('أرمل / أرملة')), DropdownMenuItem(value: 'متزوج', child: Text('متزوج'))], onChanged: (v) => setState(() => status = v)),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(value: city, decoration: const InputDecoration(labelText: 'المحافظة'), items: governorates.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(), onChanged: (v) => setState(() => city = v)),
      if (gender == 'رجل') CheckboxListTile(contentPadding: EdgeInsets.zero, activeColor: pink, value: polygamy, title: const Text('إظهار من يقبلون التعدد / الزواج الثاني'), onChanged: (v) => setState(() => polygamy = v ?? false)),
      const SizedBox(height: 16),
      FilledButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تطبيق معايير البحث تجريبياً. ربط نتائج البحث الفعلية يحتاج قاعدة بيانات.'))), icon: const Icon(Icons.search), label: const Text('بحث عن شريك'), style: FilledButton.styleFrom(backgroundColor: pink, padding: const EdgeInsets.all(15))),
    ]),
  );
}

class SubscriptionPage extends StatelessWidget {
  const SubscriptionPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الاشتراك الشهري'), backgroundColor: pale),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [Color(0xFFFFD6EB), Color(0xFFE9D8FF), Color(0xFFD9FAFF)])), child: const Column(children: [
        Icon(Icons.workspace_premium, size: 54, color: purple), SizedBox(height: 12),
        Text('عضوية نسيب المميزة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink)),
        SizedBox(height: 8), Text('اشترك شهرياً لفتح الرسائل وبدء محادثات جديدة.', textAlign: TextAlign.center),
      ])),
      const SizedBox(height: 18),
      const ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('التسجيل وإنشاء الحساب مجاناً')),
      const ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('استقبال الرسائل والرد عليها مجاناً')),
      const ListTile(leading: Icon(Icons.lock_open, color: purple), title: Text('الاشتراك الشهري لفتح إرسال الرسائل وبدء محادثات جديدة')),
      const SizedBox(height: 12),
      FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('سيتم تفعيل الدفع بعد تحديد السعر وربط بوابة الدفع.'))), style: FilledButton.styleFrom(backgroundColor: pink, padding: const EdgeInsets.all(16)), child: const Text('الاشتراك الآن')),
      const Padding(padding: EdgeInsets.only(top: 14), child: Text('لم يتم تحديد سعر الاشتراك بعد. هذه شاشة تجريبية ولا تخصم أي مبلغ.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54))),
    ]),
  );
}

class LikesPage extends StatelessWidget {
  const LikesPage({super.key});
  @override
  Widget build(BuildContext context) => const EmptyPage(icon: Icons.favorite_border, title: 'الإعجابات', subtitle: 'هنا ستجد الأشخاص الذين أُعجبت بهم أو أبدوا إعجابهم بك.');
}
class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('الرسائل', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 8),
    const Text('التسجيل مجاني، والرد على الرسائل الواردة مجاني. الاشتراك الشهري مطلوب لبدء محادثات جديدة وفتح المراسلة.', style: TextStyle(color: Colors.black54, height: 1.5)),
    const SizedBox(height: 18),
    Card(color: Colors.white, child: ListTile(leading: const CircleAvatar(backgroundColor: Color(0xFFFFD6EB), child: Icon(Icons.person, color: pink)), title: const Text('رسالة واردة تجريبية'), subtitle: const Text('يمكنك الرد مجاناً'), trailing: FilledButton(onPressed: () => _replyInfo(context), style: FilledButton.styleFrom(backgroundColor: pink), child: const Text('رد مجاناً')))),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(colors: [Color(0xFFFFD6EB), Color(0xFFE9D8FF)])), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('افتح باب التعارف 💗', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: ink)),
      const SizedBox(height: 6), const Text('اشترك شهرياً لبدء محادثات جديدة ومراسلة الأشخاص الذين تهتم بهم.'),
      const SizedBox(height: 12), FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SubscriptionPage())), icon: const Icon(Icons.workspace_premium), label: const Text('عرض الاشتراك الشهري'), style: FilledButton.styleFrom(backgroundColor: purple)),
    ])),
    const Padding(padding: EdgeInsets.only(top: 16), child: Text('واجهة توضيحية: الدفع والرسائل الفعلية غير مربوطين بعد.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54))),
  ]);
  static void _replyInfo(BuildContext context) => showDialog<void>(context: context, builder: (_) => AlertDialog(title: const Text('الرد مجاني'), content: const Text('يمكن الرد على الرسائل الواردة مجاناً. تفعيل إرسال الرسائل فعلياً يحتاج ربط خدمة المحادثات.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))]));
}
class EmptyPage extends StatelessWidget {
  final IconData icon; final String title, subtitle;
  const EmptyPage({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(28),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 100, height: 100, decoration: BoxDecoration(shape: BoxShape.circle, color: pink.withOpacity(.10), boxShadow: [BoxShadow(color: cyan.withOpacity(.18), blurRadius: 30)]), child: Icon(icon, size: 48, color: pink)),
      const SizedBox(height: 18), Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: ink)),
      const SizedBox(height: 8), Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, height: 1.6)),
    ]),
  ));
}
