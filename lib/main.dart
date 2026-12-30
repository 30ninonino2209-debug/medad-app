import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MedadApp());
}

class MedadColors {
  static const bg = Color(0xFF141328);
  static const surface = Color(0xFF201F3D);
  static const surfaceLight = Color(0xFF2A2950);
  static const border = Color(0xFF34335E);
  static const text = Color(0xFFF0ECE3);
  static const muted = Color(0xFFA6A5C7);
  static const accent = Color(0xFFE0B36B);
  static const accentSoft = Color(0xFF8A94F2);
}

class MedadApp extends StatelessWidget {
  const MedadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مِداد',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'DZ'),
      supportedLocales: const [Locale('ar', 'DZ'), Locale('ar', 'SA')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: MedadColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: MedadColors.accent,
          secondary: MedadColors.accentSoft,
          surface: MedadColors.surface,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: MedadColors.bg,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const MainShell(),
    );
  }
}

class PostItem {
  PostItem({
    required this.id,
    required this.category,
    required this.content,
    required this.timeAgo,
    this.likes = 0,
    this.liked = false,
    this.saved = false,
    List<String>? comments,
  }) : comments = comments ?? [];

  final String id;
  final String category;
  final String content;
  final String timeAgo;
  int likes;
  bool liked;
  bool saved;
  final List<String> comments;
}

class ChapterItem {
  ChapterItem({
    required this.number,
    required this.title,
    required this.body,
  });

  final String number;
  final String title;
  final String body;

  int get wordCount =>
      body.trim().isEmpty ? 0 : body.trim().split(RegExp(r'\s+')).length;

  int get estimatedWordPages => math.max(1, (wordCount / 250).round());
}

class BookItem {
  BookItem({
    required this.title,
    required this.category,
    required this.description,
    required this.accentColor,
    required this.chapters,
  });

  final String title;
  final String category;
  final String description;
  final Color accentColor;
  final List<ChapterItem> chapters;
}

class ReportItem {
  ReportItem({
    required this.user,
    required this.reason,
    required this.snippet,
    this.status = 'بانتظار المراجعة',
  });

  final String user;
  final String reason;
  final String snippet;
  String status;
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final List<PostItem> _posts = [
    PostItem(
      id: '1',
      category: 'خواطر',
      timeAgo: 'منذ ساعتين',
      likes: 42,
      content:
          'بعضُ البيوتِ لا نعرفُ أننا نحبُّها إلا حين نُغلِقُ نوافذَها للمرّةِ الأخيرة. الذاكرةُ لا تسكنُ الصورَ المعلَّقة فقط، بل تتخبَّأُ في رائحةِ الخشبِ بعد المطر.',
      comments: ['سطور تشبه الحنين الصادق.'],
    ),
    PostItem(
      id: '2',
      category: 'مقتطفات',
      timeAgo: 'أمس',
      likes: 68,
      content:
          '«لم أكن أكتبُ كي أُفهَمَ، بل كي أَمنحَ صَمتي مِقعدًا بجانبِ النافذة، يرى فيه البحرَ دونَ أن يضطرَّ للحديثِ عن العاصفة.»',
    ),
  ];

  final List<BookItem> _books = [
    BookItem(
      title: 'رسائل من خلف الغسق',
      category: 'رواية',
      description: 'رواية هادئة عن مدينة ساحلية قديمة ورسائل مخبوءة أمام نافذة لا تنطفئ أضواؤها.',
      accentColor: const Color(0xFF4F5D95),
      chapters: [
        ChapterItem(
          number: 'الفصل الأول',
          title: 'النافذة التي تطل على الميناء القديم',
          body: '''كانت النافذة الخشبية في الطابق الثاني هي الشيء الوحيد في ذلك البيت الذي لم تستطع السنون أن تقنعه بالانغلاق. كلما هبّت ريح البحر الرطبة، أصدرت المفصلات أنينًا خافتًا يشبه صوت كاتب قديم يفتح دفاتره بعد طول هجر.

جلستُ تلك الليلة على المقعد المقابل للطاولة المنخفضة، وأمامي دفتر مفتوح لم أكتب فيه بعد سطرًا واحدًا. كنتُ أراقب انعكاس الفوانيس المتناثرة على أسطح البيوت الحجرية المنحدرة نحو المرفأ، وأحاول أن أتذكر متى توقفنا عن عدّ القوارب العائدة في آخر النهار.

عندما تفتح فصلًا طويلًا في آخر الليل (ما يعادل 10 إلى 20 صفحة وورد)، لا يعود الزمن يركض خلفك بالعجلة المعتادة؛ يتوقف قليلًا ويجلس بجانبك ليُصغي معك إلى الحكاية.''',
        ),
        ChapterItem(
          number: 'الفصل الثاني',
          title: 'خيطٌ أزرق باهت',
          body: '''استيقظتُ في الصباح التالي على ضوء شمس رماديّ رقيق ترشّحه غيوم البحر الخفيفة. كانت حزمة الرسائل ما تزال بجوار الدفتر المفتوح كرفيق سهر معي حتى الفجر.

أعاد إليّ الحرفي العجوز الحزمة برفق وقال إن هذا الخيط الأزرق لا يُستعمل هنا إلا في دفاتر البحّارة ورسّامي الخرائط. وهناك، عند الطرف الغربي من المرفأ، قد أجد الجزء المفقود من الحكاية.''',
        ),
      ],
    ),
    BookItem(
      title: 'ظلال الحبر والليل',
      category: 'مجموعة قصصية',
      description: 'قصص قصيرة مكتوبة تحت مصباح المكتب والمطر يطرق الزجاج.',
      accentColor: const Color(0xFF7B5E57),
      chapters: [
        ChapterItem(
          number: 'القصة الأولى',
          title: 'حكاية المصباح النحاسي والمطر',
          body: '''كان للمطر في تلك الأمسية صوتٌ رتيب يشبه نقر الأصابع فوق غلاف كتاب سميك. جلستُ إلى مكتبي الخشبي وقد أضأتُ المصباح النحاسي الوحيد الذي يغمر الصفحات بضوء ذهبي دافئ، بينما يتدرج الليل خارج النافذة إلى زرقة عميقة ساكنة.''',
        ),
      ],
    ),
  ];

  final List<String> _groupChat = [
    'المؤسس: أهلًا بكم في مجموعة تأليف الكتاب الجامع «مذكرات الغسق».',
    'كاتب مشارك: رفعتُ مسودة الفصل الأول للمراجعة وفق الفهرس.',
  ];

  final List<ReportItem> _reports = [
    ReportItem(
      user: 'حساب تجريبي #104',
      reason: 'محتوى سياسي / جدلي مخالف لسياسة المنصة',
      snippet: 'رسالة داخل دردشة مجموعة (بانتظار مراجعة الإدارة)',
    ),
    ReportItem(
      user: 'حساب تجريبي #209',
      reason: 'كلام غير لائق / بلاغ من قارئ',
      snippet: 'تعليق مبلغ عنه تحت أحد المنشورات',
    ),
  ];

  void _openNewPostDialog() {
    final controller = TextEditingController();
    String category = 'خواطر';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: MedadColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          right: 20,
          left: 20,
          top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('نشر خاطرة أو منشور جديد',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: category,
              dropdownColor: MedadColors.surfaceLight,
              decoration: const InputDecoration(
                labelText: 'التصنيف',
                border: OutlineInputBorder(),
              ),
              items: const ['خواطر', 'نصوص قصيرة', 'مقتطفات']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => category = v ?? 'خواطر',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'اكتب نصك التفاعلي هنا...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: MedadColors.accent,
                foregroundColor: MedadColors.bg,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () {
                if (controller.text.trim().isEmpty) return;
                setState(() {
                  _posts.insert(
                    0,
                    PostItem(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      category: category,
                      content: controller.text.trim(),
                      timeAgo: 'الآن',
                    ),
                  );
                });
                Navigator.pop(ctx);
              },
              child: const Text('نشر', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  void _openImportChapterDialog() {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    int bookIdx = 0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: MedadColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          right: 20,
          left: 20,
          top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('إضافة / استيراد فصل لكتاب',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text(
                'ألصق نص الفصل المستخرج من ملف (TXT / DOCX / PDF) ليُعاد تنسيقه تلقائيًا داخل القارئ.',
                style: TextStyle(fontSize: 12, color: MedadColors.muted),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: bookIdx,
                dropdownColor: MedadColors.surfaceLight,
                decoration: const InputDecoration(
                  labelText: 'الكتاب',
                  border: OutlineInputBorder(),
                ),
                items: List.generate(
                  _books.length,
                  (i) => DropdownMenuItem(value: i, child: Text(_books[i].title)),
                ),
                onChanged: (v) => bookIdx = v ?? 0,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'عنوان الفصل',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: bodyCtrl,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: 'ألصق نص الفصل هنا (حتى 20 صفحة وورد)...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: MedadColors.accent,
                  foregroundColor: MedadColors.bg,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  if (titleCtrl.text.trim().isEmpty || bodyCtrl.text.trim().isEmpty) {
                    return;
                  }
                  setState(() {
                    final target = _books[bookIdx];
                    target.chapters.add(
                      ChapterItem(
                        number: 'الفصل ${target.chapters.length + 1}',
                        title: titleCtrl.text.trim(),
                        body: bodyCtrl.text.trim(),
                      ),
                    );
                  });
                  Navigator.pop(ctx);
                },
                child: const Text('إضافة إلى المكتبة',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildFeedTab(),
      _buildLibraryTab(),
      _buildGroupsTab(),
      _buildAdminTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.auto_stories, color: MedadColors.accent),
            SizedBox(width: 8),
            Text('مِداد', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          if (_index == 0)
            IconButton(
              icon: const Icon(Icons.add_circle_outline, color: MedadColors.accent),
              tooltip: 'نشر خاطرة جديدة',
              onPressed: _openNewPostDialog,
            ),
          if (_index == 1)
            IconButton(
              icon: const Icon(Icons.upload_file, color: MedadColors.accent),
              tooltip: 'إضافة / استيراد فصل',
              onPressed: _openImportChapterDialog,
            ),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF191834),
        indicatorColor: MedadColors.accent.withOpacity(0.18),
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome, color: MedadColors.accent),
            label: 'الخواطر',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book, color: MedadColors.accent),
            label: 'المكتبة',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups, color: MedadColors.accent),
            label: 'المجموعات',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield, color: MedadColors.accent),
            label: 'الإدارة',
          ),
        ],
      ),
    );
  }

  Widget _buildFeedTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _posts.length,
      itemBuilder: (ctx, i) {
        final p = _posts[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: MedadColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: MedadColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(p.timeAgo,
                      style: const TextStyle(fontSize: 12, color: MedadColors.muted)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: MedadColors.accentSoft.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(p.category,
                        style: const TextStyle(
                            fontSize: 11,
                            color: MedadColors.accentSoft,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(p.content,
                  style: const TextStyle(fontSize: 16, height: 1.85)),
              const Divider(height: 24, color: MedadColors.border),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        p.liked = !p.liked;
                        p.likes += p.liked ? 1 : -1;
                      });
                    },
                    icon: Icon(
                      p.liked ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                      color: p.liked ? Colors.redAccent : MedadColors.muted,
                    ),
                    label: Text('${p.likes}',
                        style: const TextStyle(color: MedadColors.text)),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(
                      p.saved ? Icons.bookmark : Icons.bookmark_border,
                      color: p.saved ? MedadColors.accent : MedadColors.muted,
                    ),
                    onPressed: () => setState(() => p.saved = !p.saved),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLibraryTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _books.length,
      itemBuilder: (ctx, i) {
        final book = _books[i];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => BookReaderPage(book: book)),
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 18),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: MedadColors.surface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: MedadColors.border),
            ),
            child: Row(
              children: [
                _BookCover3D(
                  title: book.title,
                  color: book.accentColor,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(book.category,
                          style: const TextStyle(
                              fontSize: 11,
                              color: MedadColors.accent,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(book.title,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(book.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 12, color: MedadColors.muted, height: 1.5)),
                      const SizedBox(height: 10),
                      Text('${book.chapters.length} فصول • اضغط للقراءة الهادئة',
                          style: const TextStyle(
                              fontSize: 11, color: MedadColors.accentSoft)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGroupsTab() {
    final msgCtrl = TextEditingController();
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: MedadColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: MedadColors.accent.withOpacity(0.35)),
          ),
          child: const Row(
            children: [
              Icon(Icons.menu_book, color: MedadColors.accent),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('مجموعة الكتاب الجامع: مذكرات الغسق',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('تسلسل الكتاب: المقدمة ← الفصل 1 ← الفصل 2 (قيد المراجعة)',
                        style: TextStyle(fontSize: 11, color: MedadColors.muted)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _groupChat.length,
            itemBuilder: (ctx, i) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: MedadColors.surfaceLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(_groupChat[i], style: const TextStyle(fontSize: 14)),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: msgCtrl,
                  decoration: InputDecoration(
                    hintText: 'اكتب رسالة في دردشة المجموعة...',
                    filled: true,
                    fillColor: MedadColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: MedadColors.border),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                style: IconButton.styleFrom(
                  backgroundColor: MedadColors.accent,
                  foregroundColor: MedadColors.bg,
                ),
                icon: const Icon(Icons.send),
                onPressed: () {
                  if (msgCtrl.text.trim().isEmpty) return;
                  setState(() {
                    _groupChat.add('أنت: ${msgCtrl.text.trim()}');
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAdminTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: MedadColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: MedadColors.border),
          ),
          child: const Text(
            'لوحة الإدارة والرقابة: راجع البلاغات المتعلقة بالسياسة أو الكلام غير اللائق قبل اتخاذ قرار التحذير أو الحظر.',
            style: TextStyle(fontSize: 13, color: MedadColors.muted, height: 1.6),
          ),
        ),
        ..._reports.map((r) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: MedadColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: MedadColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(r.user,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(r.status,
                          style: const TextStyle(
                              fontSize: 11, color: MedadColors.accent)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('السبب: ${r.reason}',
                      style: const TextStyle(fontSize: 13, color: Colors.orangeAccent)),
                  const SizedBox(height: 4),
                  Text(r.snippet,
                      style: const TextStyle(fontSize: 12, color: MedadColors.muted)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () => setState(() => r.status = 'تم التحذير'),
                        child: const Text('تحذير'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        style: FilledButton.styleFrom(
                            backgroundColor: Colors.redAccent),
                        onPressed: () => setState(() => r.status = 'محظور'),
                        child: const Text('حظر الحساب'),
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }
}

class _BookCover3D extends StatelessWidget {
  const _BookCover3D({required this.title, required this.color});
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.002)
        ..rotateY(-0.28),
      child: Container(
        width: 82,
        height: 118,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [color, color.withOpacity(0.65)],
          ),
          borderRadius: const BorderRadius.horizontal(
            left: Radius.circular(10),
            right: Radius.circular(3),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.45),
              blurRadius: 12,
              offset: const Offset(-6, 8),
            ),
          ],
          border: Border(
            right: BorderSide(color: Colors.white.withOpacity(0.35), width: 4),
          ),
        ),
        padding: const EdgeInsets.all(10),
        alignment: Alignment.center,
        child: Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

class BookReaderPage extends StatefulWidget {
  const BookReaderPage({super.key, required this.book});
  final BookItem book;

  @override
  State<BookReaderPage> createState() => _BookReaderPageState();
}

class _BookReaderPageState extends State<BookReaderPage> {
  int _chapterIdx = 0;
  double _fontSize = 20;
  int _themeMode = 0;

  Color get _bg => _themeMode == 0
      ? const Color(0xFF171630)
      : _themeMode == 1
          ? const Color(0xFFF3EAD8)
          : const Color(0xFFFAF9F6);

  Color get _fg => _themeMode == 0
      ? const Color(0xFFEDE9DF)
      : const Color(0xFF231F1A);

  @override
  Widget build(BuildContext context) {
    final ch = widget.book.chapters[_chapterIdx];
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        foregroundColor: _fg,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.book.title,
                style: TextStyle(fontSize: 11, color: _fg.withOpacity(0.7))),
            Text(ch.title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.text_decrease),
            onPressed: () =>
                setState(() => _fontSize = math.max(15, _fontSize - 1)),
          ),
          IconButton(
            icon: const Icon(Icons.text_increase),
            onPressed: () =>
                setState(() => _fontSize = math.min(28, _fontSize + 1)),
          ),
          IconButton(
            icon: const Icon(Icons.palette_outlined),
            onPressed: () => setState(() => _themeMode = (_themeMode + 1) % 3),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                '${ch.number} • ${ch.wordCount} كلمة ≈ ${ch.estimatedWordPages} صفحة وورد',
                style: TextStyle(
                  fontSize: 12,
                  color: _themeMode == 0 ? MedadColors.accent : const Color(0xFF8C5A20),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                ch.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _fg,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              ch.body,
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: _fontSize, height: 2.0, color: _fg),
            ),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: _chapterIdx > 0
                      ? () => setState(() => _chapterIdx--)
                      : null,
                  child: const Text('الفصل السابق'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: MedadColors.accent,
                    foregroundColor: MedadColors.bg,
                  ),
                  onPressed: _chapterIdx < widget.book.chapters.length - 1
                      ? () => setState(() => _chapterIdx++)
                      : null,
                  child: const Text('الفصل التالي'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
