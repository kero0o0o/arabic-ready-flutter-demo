# Arabic-Ready Demo (Flutter)

One screen, two modes. Tap **Before / After** to see how most apps break in Arabic, and how the same screen looks when it's done right.

| Before | After |
|---|---|
| Layout stays left-to-right | Full RTL layout |
| Machine-translated copy ("الدفع خارج" for *Check out*) | Natural Arabic written by a native speaker ("إتمام الشراء") |
| `349.00 SAR`, `4.5 (120 reviews)` | `٣٤٩ ر.س`, `٤٫٥ (١٢٠ تقييم)` |
| Long product names overflow the card | Safe layouts with `Expanded` + ellipsis |
| English dates mixed into Arabic text | Localized dates |

![Before and after: the same Flutter screen without and with Arabic support](screenshots/before_after.png)

## What makes the "After" version work

- The app declares Arabic: `locale`, `supportedLocales` and the `flutter_localizations` delegates, so Flutter flips the whole layout to RTL.
- `EdgeInsetsDirectional` and `CrossAxisAlignment.start` instead of hard-coded left/right.
- Icons such as `Icons.arrow_forward` mirror automatically.
- Arabic-Indic digits and the local currency format.
- Rows that hold text use `Expanded`, `maxLines` and `TextOverflow.ellipsis`.

## Run it

```bash
flutter create .      # adds the platform folders, keeps lib/ and pubspec.yaml
flutter pub get
flutter run
```

Needs Flutter 3.27 or newer.

---

**Built by Kero, Flutter developer.** I make Flutter apps Arabic-ready, add new features to existing apps, and build complete apps from scratch.
Need help with your app? Message me on LinkedIn.
