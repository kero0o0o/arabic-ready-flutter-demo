// Arabic-Ready Demo — by Kero
// One screen, two modes:
//   BEFORE: how most apps look in Arabic (LTR layout, machine translation,
//           wrong number format, text overflow).
//   AFTER:  the same screen done right (RTL, native Arabic copy,
//           Arabic-Indic digits, safe layouts, mirrored icons).

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const ArabicReadyDemo());

class ArabicReadyDemo extends StatefulWidget {
  const ArabicReadyDemo({super.key});

  @override
  State<ArabicReadyDemo> createState() => _ArabicReadyDemoState();
}

class _ArabicReadyDemoState extends State<ArabicReadyDemo> {
  bool fixed = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arabic-Ready Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0F766E),
      ),
      // The classic bug: the app never declares Arabic, so Flutter
      // lays everything out left-to-right even though the text is Arabic.
      locale: fixed ? const Locale('ar') : const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // On a wide screen (Chrome, desktop) show the app inside a phone frame.
      builder: (context, child) => PhoneFrame(child: child!),
      home: StoreScreen(
        fixed: fixed,
        onToggle: (value) => setState(() => fixed = value),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Phone frame for wide screens, so screenshots from Chrome look like a phone
// ---------------------------------------------------------------------------

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) return child;

        final height = math.min(844.0, constraints.maxHeight - 48);
        const width = 390.0;
        final media = MediaQuery.of(context);

        return ColoredBox(
          color: const Color(0xFF13201F),
          child: Center(
            child: Container(
              width: width + 20,
              height: height + 20,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(48),
                boxShadow: const [
                  BoxShadow(color: Color(0x66000000), blurRadius: 40),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(38),
                child: MediaQuery(
                  data: media.copyWith(
                    size: Size(width, height),
                    padding: const EdgeInsets.only(top: 12),
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Copy: machine-translated (before) vs written by a native speaker (after)
// ---------------------------------------------------------------------------

class Strings {
  const Strings(this.fixed);
  final bool fixed;

  String get title => fixed ? 'سوق' : 'المتجر الخاص بك';
  String get search => fixed ? 'ابحث عن منتج' : 'بحث عن المنتجات هنا...';
  String get banner => fixed
      ? 'خصم ${arDigits('30')}٪ على كل المنتجات — اليوم بس'
      : 'خصم عظيم على كل الأشياء اليوم فقط!!';
  String get delivery =>
      fixed ? 'يوصلك الطلب: ${arDigits('24')} ديسمبر' : 'سوف يصل: Dec 24';
  String get addToCart => fixed ? 'أضف للسلة' : 'أضف إلى عربة';
  String get total => 'المجموع:';
  String get checkout => fixed ? 'إتمام الشراء' : 'الدفع خارج';
  List<String> get categories => fixed
      ? const ['الكل', 'إلكترونيات', 'أزياء', 'إكسسوارات']
      : const ['الكل', 'إلكترونيات', 'الأزياء والملابس والإكسسوارات'];

  String price(double value) => fixed
      ? '${arDigits(value.toStringAsFixed(0))} ر.س'
      : '${value.toStringAsFixed(2)} SAR';

  String rating(double stars, int reviews) => fixed
      ? '${arDigits(stars.toString())} (${arDigits('$reviews')} تقييم)'
      : '$stars ($reviews reviews)';
}

/// Converts Western digits to Arabic-Indic digits (٠١٢٣٤٥٦٧٨٩).
String arDigits(String input) {
  const western = '0123456789';
  const arabic = '٠١٢٣٤٥٦٧٨٩';
  final out = StringBuffer();
  for (final ch in input.split('')) {
    final i = western.indexOf(ch);
    if (i >= 0) {
      out.write(arabic[i]);
    } else if (ch == '.') {
      out.write('٫');
    } else {
      out.write(ch);
    }
  }
  return out.toString();
}

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class Product {
  const Product({
    required this.nameBefore,
    required this.nameAfter,
    required this.price,
    required this.stars,
    required this.reviews,
    required this.icon,
    required this.color,
  });

  final String nameBefore;
  final String nameAfter;
  final double price;
  final double stars;
  final int reviews;
  final IconData icon;
  final Color color;
}

const products = [
  Product(
    nameBefore: 'سماعات الرأس اللاسلكية البلوتوث مع إلغاء الضوضاء النشط',
    nameAfter: 'سماعات بلوتوث بعزل الضوضاء',
    price: 349,
    stars: 4.5,
    reviews: 120,
    icon: Icons.headphones,
    color: Color(0xFF0F766E),
  ),
  Product(
    nameBefore: 'ساعة اليد الذكية للياقة البدنية',
    nameAfter: 'ساعة ذكية رياضية',
    price: 599,
    stars: 4.8,
    reviews: 86,
    icon: Icons.watch,
    color: Color(0xFFB45309),
  ),
  Product(
    nameBefore: 'حقيبة الظهر الجلد للحاسوب المحمول',
    nameAfter: 'شنطة ظهر جلد للابتوب',
    price: 275,
    stars: 4.2,
    reviews: 45,
    icon: Icons.backpack,
    color: Color(0xFF7C3AED),
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key, required this.fixed, required this.onToggle});

  final bool fixed;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final s = Strings(fixed);
    final scheme = Theme.of(context).colorScheme;
    final total = products.fold<double>(0, (sum, p) => sum + p.price);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
        title: Text(s.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            // The demo switch itself always stays in English, left to right.
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: false,
                    icon: Icon(Icons.close),
                    label: Text('Before'),
                  ),
                  ButtonSegment(
                    value: true,
                    icon: Icon(Icons.check),
                    label: Text('After'),
                  ),
                ],
                selected: {fixed},
                onSelectionChanged: (value) => onToggle(value.first),
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: s.search,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              isDense: true,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.banner,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.local_shipping_outlined,
                        size: 18, color: scheme.onPrimaryContainer),
                    const SizedBox(width: 6),
                    Text(s.delivery,
                        style: TextStyle(color: scheme.onPrimaryContainer)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final (i, c) in s.categories.indexed)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: i == 0,
                      onSelected: (_) {},
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final p in products) ProductCard(product: p, s: s),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: scheme.surface,
            border: Border(top: BorderSide(color: scheme.outlineVariant)),
          ),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.total, style: TextStyle(color: scheme.outline)),
                  Text(
                    s.price(total),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const Spacer(),
              FilledButton(
                onPressed: () {},
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(s.checkout),
                    const SizedBox(width: 8),
                    // arrow_forward mirrors automatically in RTL.
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.s});

  final Product product;
  final Strings s;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final name = s.fixed ? product.nameAfter : product.nameBefore;

    // BEFORE: a plain Row with no Expanded — long Arabic names overflow
    // (the yellow/black stripes you see in debug builds).
    // AFTER: Expanded + maxLines + ellipsis.
    final nameText = s.fixed
        ? Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          )
        : Text(name, style: const TextStyle(fontWeight: FontWeight.w600));

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: product.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(product.icon, color: product.color, size: 32),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [nameText]),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 16, color: Color(0xFFF59E0B)),
                      const SizedBox(width: 4),
                      Text(
                        s.rating(product.stars, product.reviews),
                        style: TextStyle(fontSize: 12, color: scheme.outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        s.price(product.price),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: scheme.primary,
                        ),
                      ),
                      const Spacer(),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add_shopping_cart, size: 16),
                        label: Text(s.addToCart),
                        style: OutlinedButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
