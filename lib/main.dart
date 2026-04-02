import 'package:flutter/material.dart';

void main() => runApp(const SapApp());

// ─── COLORS ───────────────────────────────────────────────────────────────────
const kBlue = Color(0xFF0070F2);
const kBg = Color(0xFFF5F6F8);
const kSkeleton = Color(0xFFE4E8EE);
const kSkeletonDark = Color(0xFFD0D5DE);
const kText = Color(0xFF1D2D3E);
const kSideBg = Colors.white;
const kBorder = Color(0xFFE8ECF0);

class SapApp extends StatelessWidget {
  const SapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SAP Home',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'sans-serif',
        scaffoldBackgroundColor: kBg,
        colorScheme: ColorScheme.fromSeed(seedColor: kBlue),
      ),
      home: const SapHomePage(),
    );
  }
}

// ─── HOME PAGE ────────────────────────────────────────────────────────────────
class SapHomePage extends StatefulWidget {
  const SapHomePage({super.key});

  @override
  State<SapHomePage> createState() => _SapHomePageState();
}

class _SapHomePageState extends State<SapHomePage> {
  int _navIndex = 0;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    // Simulate loading
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => _loaded = true);
    });
  }

  final _navItems = const [
    _NavItem(Icons.home_rounded, 'Home'),
    _NavItem(Icons.inbox_rounded, 'Inbox'),
    _NavItem(Icons.article_outlined, 'To Do'),
    _NavItem(Icons.shopping_basket_outlined, 'Basket'),
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: kBg,
      body: Column(
        children: [
          // ── Status bar ──────────────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: [
                const Text('9:30',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: kText)),
                const Spacer(),
                const Icon(Icons.wifi, size: 16, color: kText),
                const SizedBox(width: 4),
                const Icon(Icons.signal_cellular_alt, size: 16, color: kText),
                const SizedBox(width: 4),
                const Icon(Icons.battery_full, size: 16, color: kText),
              ],
            ),
          ),

          // ── App Bar ──────────────────────────────────────────────────────
          Container(
            color: Colors.white,
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                // SAP Logo
                Container(
                  width: 36,
                  height: 26,
                  decoration: BoxDecoration(
                    color: kBlue,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'SAP',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5),
                  ),
                ),
                const SizedBox(width: 10),
                const Text('Home',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: kText)),
                const Spacer(),
                Icon(Icons.search, color: kText.withOpacity(0.7), size: 22),
              ],
            ),
          ),

          // ── Body ─────────────────────────────────────────────────────────
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Side Rail ───────────────────────────────────────────────
                Container(
                  width: isWide ? 80 : 70,
                  color: Colors.white,
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      // FAB
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: kBlue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add,
                            color: Colors.white, size: 24),
                      ),
                      const SizedBox(height: 20),
                      // Nav items
                      ...List.generate(_navItems.length, (i) {
                        final item = _navItems[i];
                        final active = i == _navIndex;
                        return GestureDetector(
                          onTap: () => setState(() => _navIndex = i),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 4),
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: active
                                  ? kBlue.withOpacity(0.08)
                                  : Colors.transparent,
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  item.icon,
                                  color: active ? kBlue : kText.withOpacity(0.5),
                                  size: 22,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.label,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: active
                                        ? kBlue
                                        : kText.withOpacity(0.5),
                                    fontWeight: active
                                        ? FontWeight.w700
                                        : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                      const Spacer(),
                      // Avatar
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: kSkeleton,
                          border: Border.all(color: kBorder, width: 2),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: Colors.grey, size: 22),
                      ),
                    ],
                  ),
                ),

                // ── Main Content ─────────────────────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: _loaded
                        ? _LoadedContent()
                        : const _SkeletonContent(),
                  ),
                ),
              ],
            ),
          ),

          // ── Bottom indicator ──────────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(bottom: 8, top: 8),
            child: Center(
              child: Container(
                width: 120,
                height: 4,
                decoration: BoxDecoration(
                  color: kText,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem(this.icon, this.label);
}

// ─── SKELETON CONTENT ─────────────────────────────────────────────────────────
class _SkeletonContent extends StatefulWidget {
  const _SkeletonContent();

  @override
  State<_SkeletonContent> createState() => _SkeletonContentState();
}

class _SkeletonContentState extends State<_SkeletonContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Widget _box(double w, double h, {double r = 6}) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: kSkeleton.withOpacity(_anim.value),
          borderRadius: BorderRadius.circular(r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section 1 — 3 column cards
        Row(
          children: List.generate(3, (_) => Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(double.infinity, 12, r: 4),
                  const SizedBox(height: 6),
                  _box(140, 10, r: 4),
                  const SizedBox(height: 10),
                  _box(double.infinity, 130, r: 8),
                ],
              ),
            ),
          )),
        ),
        const SizedBox(height: 24),
        const Divider(color: kBorder, height: 1),
        const SizedBox(height: 20),

        // Section 2 — list rows
        ...List.generate(3, (i) => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _box(180, 11, r: 4),
                    const SizedBox(height: 6),
                    _box(120, 10, r: 4),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _box(double.infinity, 11, r: 4),
                    const SizedBox(height: 6),
                    _box(200, 10, r: 4),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              _box(80, 10, r: 4),
            ],
          ),
        )),
        const SizedBox(height: 12),

        // Section 3 — small cards row
        _box(200, 12, r: 4),
        const SizedBox(height: 12),
        Row(
          children: List.generate(4, (_) => Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Column(
                children: [
                  _box(double.infinity, 90, r: 12),
                  const SizedBox(height: 6),
                  _box(60, 10, r: 4),
                ],
              ),
            ),
          )),
        ),
      ],
    );
  }
}

// ─── LOADED CONTENT ───────────────────────────────────────────────────────────
class _LoadedContent extends StatelessWidget {
  final _cards = const [
    _CardData('Sales Overview', '\$2.4M', '+12.3%', kBlue, Icons.trending_up),
    _CardData('Open Orders', '148', '+5 today', Color(0xFF0E8A16), Icons.shopping_cart_outlined),
    _CardData('Pending Tasks', '23', '3 urgent', Color(0xFFDF2C14), Icons.assignment_late_outlined),
  ];

  final _todos = const [
    _TodoData('Q3 Financial Report', 'Finance · Due today', 'Review', true),
    _TodoData('Vendor Invoice #4821', 'Procurement · 2h ago', 'Approve', false),
    _TodoData('System Maintenance', 'IT · Tomorrow', 'Schedule', false),
  ];

  final _apps = const [
    _AppData(Icons.bar_chart_rounded, 'Analytics', Color(0xFFE8F0FE)),
    _AppData(Icons.people_alt_outlined, 'HR Portal', Color(0xFFE6F4EA)),
    _AppData(Icons.inventory_2_outlined, 'Inventory', Color(0xFFFCE8E6)),
    _AppData(Icons.account_balance_outlined, 'Finance', Color(0xFFFEF7E0)),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Top cards ──────────────────────────────────────────────────────
        Row(
          children: _cards.map((c) => Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: _SummaryCard(data: c),
            ),
          )).toList(),
        ),
        const SizedBox(height: 24),
        const Divider(color: kBorder, height: 1),
        const SizedBox(height: 20),

        // ── Section header ─────────────────────────────────────────────────
        Row(
          children: [
            const Text('Recent Activity',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: kText)),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: const Text('See all',
                  style: TextStyle(color: kBlue, fontSize: 13)),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // ── Todo rows ──────────────────────────────────────────────────────
        ..._todos.map((t) => _TodoRow(data: t)),
        const SizedBox(height: 24),

        // ── Quick access ───────────────────────────────────────────────────
        const Text('Quick Access',
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: kText)),
        const SizedBox(height: 12),
        Row(
          children: _apps.map((a) => Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: _AppCard(data: a),
            ),
          )).toList(),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _CardData {
  final String title, value, sub;
  final Color color;
  final IconData icon;
  const _CardData(this.title, this.value, this.sub, this.color, this.icon);
}

class _SummaryCard extends StatelessWidget {
  final _CardData data;
  const _SummaryCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(data.icon, color: data.color, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(data.title,
                    style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(data.value,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: kText)),
          const SizedBox(height: 2),
          Text(data.sub,
              style: TextStyle(
                  fontSize: 11,
                  color: data.color,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _TodoData {
  final String title, sub, action;
  final bool urgent;
  const _TodoData(this.title, this.sub, this.action, this.urgent);
}

class _TodoRow extends StatelessWidget {
  final _TodoData data;
  const _TodoRow({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kBorder),
      ),
      child: Row(
        children: [
          if (data.urgent)
            Container(
              width: 4,
              height: 36,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFDF2C14),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: kText)),
                Text(data.sub,
                    style: const TextStyle(
                        fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: kBlue,
              side: const BorderSide(color: kBlue),
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6)),
            ),
            child: Text(data.action,
                style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _AppData {
  final IconData icon;
  final String label;
  final Color bg;
  const _AppData(this.icon, this.label, this.bg);
}

class _AppCard extends StatelessWidget {
  final _AppData data;
  const _AppCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: data.bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        children: [
          Icon(data.icon, size: 28, color: kText),
          const SizedBox(height: 8),
          Text(data.label,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: kText),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}