# Al-Ribat Design System (دليل الهوية البصرية والحركة)

هذا الدليل هو المرجع العملي لأي مطوّر أو أداة ذكاء اصطناعي (Antigravity / Claude / Cursor / Codex) تبني شاشة أو نافذة جديدة في تطبيق **الرباط**.

الهدف: أن تخرج كل ميزة جديدة — من أول محاولة — بنفس الهدوء والجمال والتناسق المستوحى من **Apple iOS + Telegram** (RTL Arabic، الوضعان الفاتح والداكن).

---

## 1. الملفات الأساسية (Source of Truth)

- **الـ Tokens والأبعاد والحركة:** `lib/core/theme/app_design_tokens.dart`
- **مكتبة المكونات الجاهزة:** `lib/core/ui/design_system.dart`
- **الإشعارات والتراجع (3s countdown):** `lib/core/ui_feedback.dart` (`appSnack`)
- **القوائم العائمة المرساة:** `showAnchoredSettingsMenu`

---

## 2. جدول الاختيار الإلزامي (Use X, Never Y)

| المطلوب | استخدم | لا تستخدم |
|---|---|---|
| بطاقة / مجموعة صفوف | `InsetGroupedCard` | `Card` مسطحة أو `ListTile` مباشرة |
| شارة أيقونة | `SquircleIconBadge` | أيقونة عارية أو دائرة صلبة |
| اختيار من قائمة خيارات | `SelectablePill` | `ChoiceChip` / `FilterChip` |
| قائمة خيارات أفقية | `EdgeFadeHorizontalList` | `SingleChildScrollView` تقص النص |
| زر إجراء | `SoftActionButton` | `ElevatedButton` تقليدي |
| تحديد / إلغاء تحديد مهمة | `CircularCheckToggle` | `Checkbox` / `CheckboxListTile` |
| رأس نافذة سفلية | `AppSheetHeader` | `Row` يدوي عشوائي |
| دخول بطاقات الشبكة/القائمة | `StaggeredEntrance` | ظهور ثابت مفاجئ |
| رسالة تأكيد أو تراجع | `appSnack(..., actionLabel: 'تراجع')` | `ScaffoldMessenger.showSnackBar` |
| قائمة خيارات سياقية / حذف | `showAnchoredSettingsMenu` | `AlertDialog` عشوائي |

---

## 3. قواعد الحركة واللمس (Motion & Haptics)

1. **المدد والمنحنيات:** استورد دائماً من `AppDesignTokens`:
   - `fast` (`140ms`): تغيير حالة زر أو شريحة أو دائرة تحقق.
   - `normal` (`220ms`): فتح/إغلاق قسم (`AnimatedSize` / `AnimatedRotation`).
   - `entrance` (`320ms`): دخول شاشة أو حالة فارغة.
   - `easeOut` (`Curves.easeOutCubic`) للحركات الهادئة، و`springOut` (`Curves.easeOutBack`) للظهور الخفيف.
2. **اللمس (Haptics):**
   - `HapticFeedback.selectionClick()` عند التبديل بين خيارات أو تحديد مهمة.
   - `HapticFeedback.lightImpact()` عند فتح نافذة أو ضغط زر رئيسي.
   - `HapticFeedback.mediumImpact()` عند إتمام نقل/حذف/بدء سحب.
3. **الأداء (60fps):**
   - التزم بتحديث قيم الـ `Slider` في `onChangeEnd`.
   - استخدم `RepaintBoundary` حول البطاقات المعقدة أو الرسوم الدائرية.

---

## 4. قالب سريع لإنشاء Bottom Sheet جديدة

```dart
showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(AppDesignTokens.radiusSheet),
    ),
  ),
  builder: (_) => Directionality(
    textDirection: TextDirection.rtl,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppSheetHeader(
          icon: Icons.auto_awesome_rounded,
          title: 'عنوان النافذة',
          subtitle: 'وصف مختصر وهادئ',
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: InsetGroupedCard(
            child: ...,
          ),
        ),
      ],
    ),
  ),
);
```

---

## 5. قائمة فحص ذاتي قبل الـ Commit (UI Self-Check)

- [ ] هل استعملت `AppDesignTokens` ومكونات `design_system.dart` بدلاً من إعادة بناء أنماط مخصصة؟
- [ ] هل تبدو الشاشة مريحة ومتباينة في الوضعين **الفاتح والداكن**؟
- [ ] هل الألوان الهادئة (Soft-Tinted) مستخدمة للأزرار الثانوية والحذف (`alpha: 0.10–0.14`)؟
- [ ] هل القوائم الأفقية تستخدم `EdgeFadeHorizontalList` بدون قص حاد للنص؟
- [ ] هل كل عملية حذف/إزالة توفر `appSnack(..., actionLabel: 'تراجع')`؟
- [ ] هل الاتجاه مضبوط بـ `Directionality(textDirection: TextDirection.rtl)` ولا يوجد أي overflow؟
