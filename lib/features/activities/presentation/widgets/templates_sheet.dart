import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/features/reflections/presentation/widgets/apple_morph_route.dart';
import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';

class ActivityTemplate {
  final String title;
  final String? description;
  final ActivityType type;
  final PrayerPhase? linkedPrayer;
  final String iconName;
  final String colorHex;
  final ActivityRepetition repetition;
  final bool isMeasurable;
  final double? targetGoal;
  final String? goalUnit;

  const ActivityTemplate({
    required this.title,
    this.description,
    required this.type,
    this.linkedPrayer,
    required this.iconName,
    required this.colorHex,
    this.repetition = ActivityRepetition.daily,
    this.isMeasurable = false,
    this.targetGoal,
    this.goalUnit,
  });
}

class TemplatesSheet extends StatefulWidget {
  const TemplatesSheet({super.key});

  /// Opens [TemplatesSheet] with an Apple spatial morph from [sourceContext].
  static Future<ActivityTemplate?> open(
    BuildContext context, {
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 16,
  }) {
    final sourceRect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push<ActivityTemplate>(
      AppleMorphRoute<ActivityTemplate>(
        sourceRect: sourceRect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => const TemplatesSheet(),
      ),
    );
  }

  static const List<Map<String, dynamic>> _categories = [
    _worship,
    _selfDevelopment,
    _digitalWellness,
    _health,
    _finance,
    _diet,
    _relations,
    _bodyCare,
    _quitHabits,
    _home,
    _lifestyle,
  ];

  @override
  State<TemplatesSheet> createState() => _TemplatesSheetState();
}

const List<ActivityTemplate> _worshipA = [
  ActivityTemplate(
    title: 'أذكار الصباح',
    description: 'حصن المسلم بعد صلاة الفجر حتى الشروق',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.fajr,
    iconName: 'wb_sunny',
    colorHex: '#FFB74D',
  ),
  ActivityTemplate(
    title: 'أذكار المساء',
    description: 'حصن المسلم بعد صلاة العصر حتى المغرب',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.asr,
    iconName: 'nights_stay',
    colorHex: '#5C6BC0',
  ),
  ActivityTemplate(
    title: 'أذكار النوم وسورة الملك',
    description: 'الوضوء وقراءة سورة الملك وأذكار النوم',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.isha,
    iconName: 'bedtime',
    colorHex: '#3949AB',
  ),
  ActivityTemplate(
    title: 'صلاة الضحى',
    description: 'صلاة الأوابين من ارتفاع الشمس حتى قبل الظهر',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.fajr,
    iconName: 'light_mode',
    colorHex: '#FDD835',
    isMeasurable: true,
    targetGoal: 2,
    goalUnit: 'ركعة',
  ),
  ActivityTemplate(
    title: 'السنن الرواتب (12 ركعة)',
    description: 'بناء بيت في الجنة بالمحافظة على السنن القبلية والبعدية',
    type: ActivityType.independent,
    iconName: 'mosque',
    colorHex: '#10B981',
    isMeasurable: true,
    targetGoal: 12,
    goalUnit: 'ركعة',
  ),
  ActivityTemplate(
    title: 'صلاة الوتر',
    description: 'ختام صلاة الليل ولو بركعة واحدة',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.isha,
    iconName: 'star',
    colorHex: '#1E88E5',
    isMeasurable: true,
    targetGoal: 3,
    goalUnit: 'ركعة',
  ),
];

const Map<String, dynamic> _worship = {
  'name': 'العبادات والأذكار',
  'templates': [..._worshipA, ..._worshipB],
};

const List<ActivityTemplate> _worshipB = [
  ActivityTemplate(
    title: 'سورة الكهف',
    description: 'نور ما بين الجمعتين',
    type: ActivityType.independent,
    iconName: 'menu_book',
    colorHex: '#8D6E63',
    repetition: ActivityRepetition.weekly,
    isMeasurable: true,
    targetGoal: 1,
    goalUnit: 'سورة',
  ),
  ActivityTemplate(
    title: 'ورد القرآن (تلاوة)',
    description: 'قراءة جزء أو صفحات ثابتة بتدبر يومياً',
    type: ActivityType.independent,
    iconName: 'menu_book',
    colorHex: '#4CAF50',
    isMeasurable: true,
    targetGoal: 20,
    goalUnit: 'صفحة',
  ),
  ActivityTemplate(
    title: 'حفظ وجه جديد من القرآن',
    description: 'حفظ صفحة جديدة وتثبيتها بعد الفجر',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.fajr,
    iconName: 'auto_stories',
    colorHex: '#059669',
    isMeasurable: true,
    targetGoal: 1,
    goalUnit: 'صفحة',
  ),
  ActivityTemplate(
    title: 'مراجعة المحفوظ من القرآن',
    description: 'تثبيت الحفظ السابق لتجنب التفلت',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.asr,
    iconName: 'repeat',
    colorHex: '#0D9488',
    isMeasurable: true,
    targetGoal: 5,
    goalUnit: 'صفحة',
  ),
  ActivityTemplate(
    title: 'صلاة قيام الليل',
    description: 'شرف المؤمن ومناجاة في جوف الليل',
    type: ActivityType.independent,
    iconName: 'nights_stay',
    colorHex: '#1A237E',
    isMeasurable: true,
    targetGoal: 2,
    goalUnit: 'ركعة',
  ),
  ActivityTemplate(
    title: 'الاستغفار 100 مرة',
    description: 'تفريج الهموم وتجديد التوبة يومياً',
    type: ActivityType.independent,
    iconName: 'water_drop',
    colorHex: '#00BCD4',
    isMeasurable: true,
    targetGoal: 100,
    goalUnit: 'مرة',
  ),
  ActivityTemplate(
    title: 'الصلاة على النبي ﷺ',
    description: 'الإكثار من الصلاة على الحبيب المصطفى',
    type: ActivityType.independent,
    iconName: 'favorite',
    colorHex: '#E91E63',
    isMeasurable: true,
    targetGoal: 100,
    goalUnit: 'مرة',
  ),
  ActivityTemplate(
    title: 'صيام الإثنين والخميس',
    description: 'إحياء سنة الصيام الأسبوعية',
    type: ActivityType.independent,
    iconName: 'crescent',
    colorHex: '#7C3AED',
    repetition: ActivityRepetition.weekly,
  ),
  ActivityTemplate(
    title: 'صيام الأيام البيض',
    description: 'صيام 13 و14 و15 من كل شهر هجري',
    type: ActivityType.independent,
    iconName: 'calendar_month',
    colorHex: '#6366F1',
    repetition: ActivityRepetition.monthly,
    isMeasurable: true,
    targetGoal: 3,
    goalUnit: 'أيام',
  ),
];

const List<ActivityTemplate> _selfDevelopmentA = [
  ActivityTemplate(
    title: 'جلسة عمل عميق (Deep Work)',
    description: '45 دقيقة تركيز خالص بدون أي مشتتات على أهم هدف',
    type: ActivityType.independent,
    iconName: 'center_focus_strong',
    colorHex: '#4F46E5',
    isMeasurable: true,
    targetGoal: 45,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'تخطيط مهام الغد مساءً',
    description: 'كتابة أهم 3 أولويات قبل النوم لتبدأ يومك بوضوح',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.isha,
    iconName: 'checklist',
    colorHex: '#0EA5E9',
  ),
  ActivityTemplate(
    title: 'قراءة كتاب نافع',
    description: 'قراءة 10 صفحات مركّزة مع تدوين فائدة واحدة',
    type: ActivityType.independent,
    iconName: 'book',
    colorHex: '#6D4C41',
    isMeasurable: true,
    targetGoal: 10,
    goalUnit: 'صفحة',
  ),
  ActivityTemplate(
    title: 'تعلم لغة جديدة',
    description: 'ممارسة الاستماع والمفردات 15 دقيقة يومياً',
    type: ActivityType.independent,
    iconName: 'translate',
    colorHex: '#00897B',
    isMeasurable: true,
    targetGoal: 15,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'كتابة اليوميات والتأمل',
    description: 'تفريغ الأفكار وتوثيق النعم والدروس المستفادة',
    type: ActivityType.independent,
    iconName: 'edit',
    colorHex: '#FF9800',
  ),
  ActivityTemplate(
    title: 'الاستماع لبودكاست أو درس علمي',
    description: 'استثمار وقت المواصلات أو المشي في محتوى مثمر',
    type: ActivityType.independent,
    iconName: 'headphones',
    colorHex: '#9C27B0',
    isMeasurable: true,
    targetGoal: 20,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'تعلم مهارة تقنية أو مهنية',
    description: 'تطبيق عملي لدرس واحد في مجال تخصصك',
    type: ActivityType.independent,
    iconName: 'computer',
    colorHex: '#607D8B',
    isMeasurable: true,
    targetGoal: 1,
    goalUnit: 'درس',
  ),
  ActivityTemplate(
    title: 'مراجعة الإنجاز الأسبوعية',
    description: 'تقييم ما أُنجز هذا الأسبوع وتعديل الخطة القادمة',
    type: ActivityType.independent,
    iconName: 'insights',
    colorHex: '#10B981',
    repetition: ActivityRepetition.weekly,
  ),
];

const Map<String, dynamic> _selfDevelopment = {
  'name': 'تطوير الذات',
  'templates': [..._selfDevelopmentA, ..._selfDevelopmentB],
};

const List<ActivityTemplate> _selfDevelopmentB = [
  ActivityTemplate(
      title: 'مراجعة الأهداف',
      type: ActivityType.independent,
      iconName: 'flag',
      colorHex: '#F44336'),
  ActivityTemplate(
      title: 'التخطيط لليوم التالي',
      type: ActivityType.independent,
      iconName: 'event',
      colorHex: '#795548',
      isMeasurable: true,
      targetGoal: 5,
      goalUnit: 'دقيقة'),
  ActivityTemplate(
      title: 'مشاهدة فيديو تعليمي',
      type: ActivityType.independent,
      iconName: 'play_circle',
      colorHex: '#F44336',
      isMeasurable: true,
      targetGoal: 1,
      goalUnit: 'فيديو'),
  ActivityTemplate(
      title: 'حل ألغاز ذهنية',
      type: ActivityType.independent,
      iconName: 'extension',
      colorHex: '#CDDC39'),
  ActivityTemplate(
      title: 'جلسة تفكير إبداعي',
      type: ActivityType.independent,
      iconName: 'lightbulb',
      colorHex: '#FFC107',
      isMeasurable: true,
      targetGoal: 15,
      goalUnit: 'دقيقة'),
];

const List<ActivityTemplate> _healthA = [
  ActivityTemplate(
    title: '8000 خطوة يومياً',
    description: 'نزهة مشي يومية لتنشيط الدورة الدموية وصفاء الذهن',
    type: ActivityType.independent,
    iconName: 'directions_walk',
    colorHex: '#10B981',
    isMeasurable: true,
    targetGoal: 8000,
    goalUnit: 'خطوة',
  ),
  ActivityTemplate(
    title: 'الذهاب للصالة الرياضية',
    description: 'تمرين مقاومة ولياقة لبناء القوة البدنية',
    type: ActivityType.independent,
    iconName: 'fitness_center',
    colorHex: '#E53935',
    isMeasurable: true,
    targetGoal: 45,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'المشي 30 دقيقة',
    description: 'مشي منتظم في الهواء الطلق',
    type: ActivityType.independent,
    iconName: 'directions_walk',
    colorHex: '#43A047',
    isMeasurable: true,
    targetGoal: 30,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'تمارين الإطالة والمرونة',
    description: 'فك تيبس الظهر والرقبة بعد الجلوس الطويل',
    type: ActivityType.independent,
    iconName: 'accessibility',
    colorHex: '#FF9800',
    isMeasurable: true,
    targetGoal: 10,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'الجري 15 دقيقة',
    description: 'رفع اللياقة القلبية والتنفسية',
    type: ActivityType.independent,
    iconName: 'directions_run',
    colorHex: '#D32F2F',
    isMeasurable: true,
    targetGoal: 15,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'تمارين منزلية بوزن الجسم',
    description: 'ضغط وعقلة وتمارين وسط في المنزل',
    type: ActivityType.independent,
    iconName: 'sports_gymnastics',
    colorHex: '#FF5722',
    isMeasurable: true,
    targetGoal: 20,
    goalUnit: 'دقيقة',
  ),
];

const Map<String, dynamic> _health = {
  'name': 'الصحة والرياضة',
  'templates': [..._healthA, ..._healthB],
};

const List<ActivityTemplate> _healthB = [
  ActivityTemplate(
      title: 'ركوب الدراجة',
      type: ActivityType.independent,
      iconName: 'directions_bike',
      colorHex: '#009688',
      isMeasurable: true,
      targetGoal: 20,
      goalUnit: 'دقيقة'),
  ActivityTemplate(
      title: 'السباحة',
      type: ActivityType.independent,
      iconName: 'pool',
      colorHex: '#03A9F4'),
  ActivityTemplate(
      title: 'تمارين استرخاء',
      type: ActivityType.independent,
      iconName: 'accessibility',
      colorHex: '#9C27B0',
      isMeasurable: true,
      targetGoal: 15,
      goalUnit: 'دقيقة'),
  ActivityTemplate(
      title: 'تمارين التنفس',
      type: ActivityType.independent,
      iconName: 'air',
      colorHex: '#8BC34A',
      isMeasurable: true,
      targetGoal: 5,
      goalUnit: 'دقيقة'),
  ActivityTemplate(
      title: 'صعود السلم',
      type: ActivityType.independent,
      iconName: 'stairs',
      colorHex: '#795548',
      isMeasurable: true,
      targetGoal: 5,
      goalUnit: 'طابق'),
];

const List<ActivityTemplate> _dietA = [
  ActivityTemplate(
      title: 'شرب 8 أكواب ماء',
      type: ActivityType.independent,
      iconName: 'water_drop',
      colorHex: '#039BE5',
      isMeasurable: true,
      targetGoal: 8,
      goalUnit: 'كوب'),
  ActivityTemplate(
      title: 'تناول حصة خضروات',
      type: ActivityType.independent,
      iconName: 'eco',
      colorHex: '#4CAF50',
      isMeasurable: true,
      targetGoal: 1,
      goalUnit: 'حصة'),
  ActivityTemplate(
      title: 'تناول حصة فواكه',
      type: ActivityType.independent,
      iconName: 'apple',
      colorHex: '#F44336',
      isMeasurable: true,
      targetGoal: 1,
      goalUnit: 'حصة'),
  ActivityTemplate(
      title: 'تجنب السكر المضاف',
      type: ActivityType.independent,
      iconName: 'no_food',
      colorHex: '#9E9E9E'),
  ActivityTemplate(
      title: 'تجنب الوجبات السريعة',
      type: ActivityType.independent,
      iconName: 'fastfood',
      colorHex: '#FF5722'),
];

const Map<String, dynamic> _diet = {
  'name': 'حمية غذائية ونظام غذائي',
  'templates': [..._dietA, ..._dietB],
};

const List<ActivityTemplate> _dietB = [
  ActivityTemplate(
      title: 'تناول وجبة إفطار صحية',
      type: ActivityType.independent,
      iconName: 'breakfast_dining',
      colorHex: '#FF9800'),
  ActivityTemplate(
      title: 'صيام متقطع (16 ساعة)',
      type: ActivityType.independent,
      iconName: 'timer',
      colorHex: '#607D8B',
      isMeasurable: true,
      targetGoal: 16,
      goalUnit: 'ساعة'),
  ActivityTemplate(
      title: 'شرب شاي أخضر',
      type: ActivityType.independent,
      iconName: 'emoji_food_beverage',
      colorHex: '#8BC34A',
      isMeasurable: true,
      targetGoal: 1,
      goalUnit: 'كوب'),
  ActivityTemplate(
      title: 'تناول مكسرات نيئة',
      type: ActivityType.independent,
      iconName: 'grass',
      colorHex: '#795548',
      isMeasurable: true,
      targetGoal: 1,
      goalUnit: 'حفنة'),
  ActivityTemplate(
      title: 'الطبخ في المنزل',
      type: ActivityType.independent,
      iconName: 'restaurant',
      colorHex: '#E91E63'),
];

const List<ActivityTemplate> _relationsA = [
  ActivityTemplate(
      title: 'الاطمئنان على الوالدين',
      type: ActivityType.independent,
      iconName: 'family_restroom',
      colorHex: '#D81B60'),
  ActivityTemplate(
      title: 'التواصل مع صديق',
      type: ActivityType.independent,
      iconName: 'group',
      colorHex: '#F4511E'),
  ActivityTemplate(
      title: 'صلة الرحم',
      type: ActivityType.independent,
      iconName: 'diversity_1',
      colorHex: '#4CAF50'),
  ActivityTemplate(
      title: 'وقت جودة مع العائلة',
      type: ActivityType.independent,
      iconName: 'home',
      colorHex: '#8BC34A'),
  ActivityTemplate(
      title: 'مساعدة شخص',
      type: ActivityType.independent,
      iconName: 'volunteer_activism',
      colorHex: '#E91E63'),
];

const Map<String, dynamic> _relations = {
  'name': 'العلاقات',
  'templates': [..._relationsA, ..._relationsB],
};

const List<ActivityTemplate> _relationsB = [
  ActivityTemplate(
      title: 'لعب مع الأطفال',
      type: ActivityType.independent,
      iconName: 'child_care',
      colorHex: '#FF9800'),
  ActivityTemplate(
      title: 'هدية بسيطة',
      type: ActivityType.independent,
      iconName: 'card_giftcard',
      colorHex: '#F44336'),
  ActivityTemplate(
      title: 'الكلمة الطيبة',
      type: ActivityType.independent,
      iconName: 'forum',
      colorHex: '#2196F3'),
  ActivityTemplate(
      title: 'الاستماع بإنصات',
      type: ActivityType.independent,
      iconName: 'hearing',
      colorHex: '#9C27B0'),
  ActivityTemplate(
      title: 'زيارة مريض',
      type: ActivityType.independent,
      iconName: 'local_hospital',
      colorHex: '#F44336'),
];

const List<ActivityTemplate> _bodyCareA = [
  ActivityTemplate(
      title: 'النوم 7 ساعات',
      type: ActivityType.independent,
      iconName: 'hotel',
      colorHex: '#3F51B5'),
  ActivityTemplate(
      title: 'تنظيف الأسنان',
      type: ActivityType.independent,
      iconName: 'clean_hands',
      colorHex: '#00BCD4'),
  ActivityTemplate(
      title: 'العناية بالبشرة',
      type: ActivityType.independent,
      iconName: 'face',
      colorHex: '#FFC107'),
  ActivityTemplate(
      title: 'الاستحمام',
      type: ActivityType.independent,
      iconName: 'shower',
      colorHex: '#03A9F4'),
  ActivityTemplate(
      title: 'راحة للعين من الشاشات',
      type: ActivityType.independent,
      iconName: 'visibility_off',
      colorHex: '#607D8B'),
];

const Map<String, dynamic> _bodyCare = {
  'name': 'العناية بالصحة والجسد',
  'templates': [..._bodyCareA, ..._bodyCareB],
};

const List<ActivityTemplate> _bodyCareB = [
  ActivityTemplate(
      title: 'الجلوس بوضعية صحيحة',
      type: ActivityType.independent,
      iconName: 'airline_seat_recline_normal',
      colorHex: '#4CAF50'),
  ActivityTemplate(
      title: 'فحص طبي دوري',
      type: ActivityType.independent,
      iconName: 'medical_services',
      colorHex: '#E53935'),
  ActivityTemplate(
      title: 'استخدام خيط الأسنان',
      type: ActivityType.independent,
      iconName: 'sanitizer',
      colorHex: '#009688'),
  ActivityTemplate(
      title: 'غسل اليدين جيدًا',
      type: ActivityType.independent,
      iconName: 'wash',
      colorHex: '#2196F3'),
  ActivityTemplate(
      title: 'التعرض للشمس',
      type: ActivityType.independent,
      iconName: 'wb_sunny',
      colorHex: '#FFEB3B'),
];

const List<ActivityTemplate> _quitHabitsA = [
  ActivityTemplate(
      title: 'يوم بدون تدخين',
      type: ActivityType.independent,
      iconName: 'smoke_free',
      colorHex: '#4CAF50'),
  ActivityTemplate(
      title: 'تقليل الكافيين',
      type: ActivityType.independent,
      iconName: 'local_cafe',
      colorHex: '#795548'),
  ActivityTemplate(
      title: 'عدم تصفح الهاتف قبل النوم',
      type: ActivityType.independent,
      iconName: 'phonelink_erase',
      colorHex: '#9C27B0'),
  ActivityTemplate(
      title: 'الامتناع عن الغيبة',
      type: ActivityType.independent,
      iconName: 'record_voice_over',
      colorHex: '#F44336'),
  ActivityTemplate(
      title: 'لا للسهر',
      type: ActivityType.independent,
      iconName: 'alarm_off',
      colorHex: '#607D8B'),
];

const Map<String, dynamic> _quitHabits = {
  'name': 'ترك عادات سيئة',
  'templates': [..._quitHabitsA, ..._quitHabitsB],
};

const List<ActivityTemplate> _quitHabitsB = [
  ActivityTemplate(
      title: 'تقييد وسائل التواصل',
      type: ActivityType.independent,
      iconName: 'app_blocking',
      colorHex: '#E91E63'),
  ActivityTemplate(
      title: 'تجنب الغضب',
      type: ActivityType.independent,
      iconName: 'mood_bad',
      colorHex: '#FF9800'),
  ActivityTemplate(
      title: 'عدم قضم الأظافر',
      type: ActivityType.independent,
      iconName: 'do_not_touch',
      colorHex: '#9E9E9E'),
  ActivityTemplate(
      title: 'لا للشراء الاندفاعي',
      type: ActivityType.independent,
      iconName: 'money_off',
      colorHex: '#4CAF50'),
  ActivityTemplate(
      title: 'تجنب الشكوى',
      type: ActivityType.independent,
      iconName: 'sentiment_satisfied',
      colorHex: '#2196F3'),
];

const List<ActivityTemplate> _homeA = [
  ActivityTemplate(
      title: 'ترتيب السرير',
      type: ActivityType.independent,
      iconName: 'bed',
      colorHex: '#8BC34A'),
  ActivityTemplate(
      title: 'غسيل الأطباق',
      type: ActivityType.independent,
      iconName: 'countertops',
      colorHex: '#00BCD4'),
  ActivityTemplate(
      title: 'تنظيف الغرفة 10 دقائق',
      type: ActivityType.independent,
      iconName: 'cleaning_services',
      colorHex: '#FF9800'),
  ActivityTemplate(
      title: 'إخراج القمامة',
      type: ActivityType.independent,
      iconName: 'delete',
      colorHex: '#607D8B'),
  ActivityTemplate(
      title: 'سقي النباتات',
      type: ActivityType.independent,
      iconName: 'local_florist',
      colorHex: '#4CAF50'),
];

const Map<String, dynamic> _home = {
  'name': 'المنزل',
  'templates': [..._homeA, ..._homeB],
};

const List<ActivityTemplate> _homeB = [
  ActivityTemplate(
      title: 'تهوية المنزل',
      type: ActivityType.independent,
      iconName: 'air',
      colorHex: '#03A9F4'),
  ActivityTemplate(
      title: 'تجهيز الملابس لغد',
      type: ActivityType.independent,
      iconName: 'checkroom',
      colorHex: '#9C27B0'),
  ActivityTemplate(
      title: 'تنظيم المكتب',
      type: ActivityType.independent,
      iconName: 'desk',
      colorHex: '#795548'),
  ActivityTemplate(
      title: 'دفع الفواتير',
      type: ActivityType.independent,
      iconName: 'receipt',
      colorHex: '#E53935'),
  ActivityTemplate(
      title: 'شراء حاجيات المنزل',
      type: ActivityType.independent,
      iconName: 'shopping_cart',
      colorHex: '#FF5722'),
];

const List<ActivityTemplate> _lifestyleA = [
  ActivityTemplate(
      title: 'الاستيقاظ مبكرًا',
      type: ActivityType.independent,
      iconName: 'alarm',
      colorHex: '#FF9800'),
  ActivityTemplate(
      title: 'الامتنان لثلاثة أشياء',
      type: ActivityType.independent,
      iconName: 'favorite_border',
      colorHex: '#E91E63'),
  ActivityTemplate(
      title: 'ترشيد الاستهلاك',
      type: ActivityType.independent,
      iconName: 'savings',
      colorHex: '#4CAF50'),
  ActivityTemplate(
      title: 'التعلم من خطأ',
      type: ActivityType.independent,
      iconName: 'psychology',
      colorHex: '#9C27B0'),
  ActivityTemplate(
      title: 'تخصيص وقت هواية',
      type: ActivityType.independent,
      iconName: 'palette',
      colorHex: '#F44336'),
];

const Map<String, dynamic> _lifestyle = {
  'name': 'نمط حياة',
  'templates': [..._lifestyleA, ..._lifestyleB],
};

const List<ActivityTemplate> _lifestyleB = [
  ActivityTemplate(
      title: 'الابتعاد عن الأخبار السلبية',
      type: ActivityType.independent,
      iconName: 'tv_off',
      colorHex: '#607D8B'),
  ActivityTemplate(
      title: 'متابعة المصروفات',
      type: ActivityType.independent,
      iconName: 'account_balance_wallet',
      colorHex: '#009688'),
  ActivityTemplate(
      title: 'التنزه في الطبيعة',
      type: ActivityType.independent,
      iconName: 'park',
      colorHex: '#8BC34A'),
  ActivityTemplate(
      title: 'التبرع بشيء لا تحتاجه',
      type: ActivityType.independent,
      iconName: 'redeem',
      colorHex: '#03A9F4'),
  ActivityTemplate(
      title: 'الابتسامة',
      type: ActivityType.independent,
      iconName: 'sentiment_very_satisfied',
      colorHex: '#FFC107'),
];

const List<ActivityTemplate> _financeTemplates = [
  ActivityTemplate(
    title: 'صدقة يومية يسيرة',
    description: 'ولو بشق تمرة أو تحويل يسير لصدقة جارية',
    type: ActivityType.independent,
    iconName: 'volunteer_activism',
    colorHex: '#10B981',
  ),
  ActivityTemplate(
    title: 'تتبع المصروفات اليومية',
    description: 'تسجيل كل مصروف لرفع الوعي المالي',
    type: ActivityType.independent,
    iconName: 'receipt_long',
    colorHex: '#0EA5E9',
  ),
  ActivityTemplate(
    title: 'يوم بلا إنفاق كمالي',
    description: 'الاكتفاء بالضروريات فقط وتجنب المشتريات العشوائية',
    type: ActivityType.independent,
    iconName: 'savings',
    colorHex: '#8B5CF6',
  ),
  ActivityTemplate(
    title: 'ادخار أسبوعي منظم',
    description: 'تخصيص مبلغ ثابت للطوارئ أو الاستثمار',
    type: ActivityType.independent,
    iconName: 'account_balance_wallet',
    colorHex: '#14B8A6',
    repetition: ActivityRepetition.weekly,
  ),
  ActivityTemplate(
    title: 'مراجعة الميزانية الشهرية',
    description: 'تقييم الدخل والمصروفات والالتزامات والصدقات',
    type: ActivityType.independent,
    iconName: 'analytics',
    colorHex: '#3B82F6',
    repetition: ActivityRepetition.monthly,
  ),
  ActivityTemplate(
    title: 'تعلم مهارة مالية أو استثمارية',
    description: 'قراءة مقال أو درس حول الإدارة المالية الحلال',
    type: ActivityType.independent,
    iconName: 'trending_up',
    colorHex: '#F59E0B',
    repetition: ActivityRepetition.weekly,
    isMeasurable: true,
    targetGoal: 20,
    goalUnit: 'دقيقة',
  ),
];

const Map<String, dynamic> _finance = {
  'name': 'المال والصدقة',
  'templates': _financeTemplates,
};

const List<ActivityTemplate> _digitalWellnessTemplates = [
  ActivityTemplate(
    title: 'صباح بلا تصفح عشوائي',
    description: 'عدم فتح مواقع التواصل أول 45 دقيقة بعد الاستيقاظ',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.fajr,
    iconName: 'phonelink_off',
    colorHex: '#6366F1',
    isMeasurable: true,
    targetGoal: 45,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'ترك الشاشات قبل النوم',
    description: 'إبعاد الهاتف قبل النوم بـ 30 دقيقة لنوم أعمق',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.isha,
    iconName: 'bedtime',
    colorHex: '#3B82F6',
    isMeasurable: true,
    targetGoal: 30,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'قيلولة السُّنّة',
    description: 'راحة خفيفة 20 دقيقة لتجديد النشاط بعد الظهر',
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.dhuhr,
    iconName: 'snooze',
    colorHex: '#0EA5E9',
    isMeasurable: true,
    targetGoal: 20,
    goalUnit: 'دقيقة',
  ),
  ActivityTemplate(
    title: 'نوم مبكر منتظم',
    description: 'الاستعداد للنوم قبل الساعة 11 مساءً للاستيقاظ للفجر',
    type: ActivityType.independent,
    iconName: 'nights_stay',
    colorHex: '#4F46E5',
  ),
  ActivityTemplate(
    title: 'تنظيف الإشعارات والتطبيقات',
    description: 'إلغاء الإشعارات المشتتة ومتابعة الحسابات المفيدة فقط',
    type: ActivityType.independent,
    iconName: 'notifications_off',
    colorHex: '#EC4899',
    repetition: ActivityRepetition.weekly,
  ),
  ActivityTemplate(
    title: 'خلوة أسبوعية بلا إنترنت',
    description: 'ساعتان للطبيعة أو العائلة أو القراءة الورقية',
    type: ActivityType.independent,
    iconName: 'nature_people',
    colorHex: '#10B981',
    repetition: ActivityRepetition.weekly,
    isMeasurable: true,
    targetGoal: 120,
    goalUnit: 'دقيقة',
  ),
];

const Map<String, dynamic> _digitalWellness = {
  'name': 'الهدوء الرقمي والنوم',
  'templates': _digitalWellnessTemplates,
};

const Map<String, IconData> _iconsA = {
  'wb_sunny': Icons.wb_sunny,
  'nights_stay': Icons.nights_stay,
  'bedtime': Icons.bedtime,
  'light_mode': Icons.light_mode,
  'star': Icons.star,
  'menu_book': Icons.menu_book,
  'book': Icons.book,
  'translate': Icons.translate,
  'fitness_center': Icons.fitness_center,
  'directions_walk': Icons.directions_walk,
  'water_drop': Icons.water_drop,
  'family_restroom': Icons.family_restroom,
  'group': Icons.group,
  'favorite': Icons.favorite,
  'edit': Icons.edit,
  'headphones': Icons.headphones,
  'computer': Icons.computer,
  'flag': Icons.flag,
  'event': Icons.event,
  'play_circle': Icons.play_circle,
  'extension': Icons.extension,
  'lightbulb': Icons.lightbulb,
  'accessibility': Icons.accessibility,
  'directions_run': Icons.directions_run,
  'sports_gymnastics': Icons.sports_gymnastics,
  'directions_bike': Icons.directions_bike,
  'pool': Icons.pool,
  'air': Icons.air,
  'stairs': Icons.stairs,
  'eco': Icons.eco,
  'apple': Icons.apple,
  'no_food': Icons.no_food,
  'fastfood': Icons.fastfood,
  'breakfast_dining': Icons.breakfast_dining,
  'timer': Icons.timer,
  'emoji_food_beverage': Icons.emoji_food_beverage,
  'grass': Icons.grass,
  'restaurant': Icons.restaurant,
  'diversity_1': Icons.diversity_1,
  'home': Icons.home,
  'volunteer_activism': Icons.volunteer_activism,
  'child_care': Icons.child_care,
};

const Map<String, IconData> _iconsB = {
  'card_giftcard': Icons.card_giftcard,
  'forum': Icons.forum,
  'hearing': Icons.hearing,
  'local_hospital': Icons.local_hospital,
  'hotel': Icons.hotel,
  'clean_hands': Icons.clean_hands,
  'face': Icons.face,
  'shower': Icons.shower,
  'visibility_off': Icons.visibility_off,
  'airline_seat_recline_normal': Icons.airline_seat_recline_normal,
  'medical_services': Icons.medical_services,
  'sanitizer': Icons.sanitizer,
  'wash': Icons.wash,
  'smoke_free': Icons.smoke_free,
  'local_cafe': Icons.local_cafe,
  'phonelink_erase': Icons.phonelink_erase,
  'record_voice_over': Icons.record_voice_over,
  'alarm_off': Icons.alarm_off,
  'app_blocking': Icons.app_blocking,
  'mood_bad': Icons.mood_bad,
  'do_not_touch': Icons.do_not_touch,
  'money_off': Icons.money_off,
  'sentiment_satisfied': Icons.sentiment_satisfied,
  'bed': Icons.bed,
  'countertops': Icons.countertops,
  'cleaning_services': Icons.cleaning_services,
  'delete': Icons.delete,
  'local_florist': Icons.local_florist,
  'checkroom': Icons.checkroom,
  'desk': Icons.desk,
  'receipt': Icons.receipt,
  'shopping_cart': Icons.shopping_cart,
  'alarm': Icons.alarm,
  'favorite_border': Icons.favorite_border,
  'savings': Icons.savings,
  'psychology': Icons.psychology,
  'palette': Icons.palette,
  'tv_off': Icons.tv_off,
  'account_balance_wallet': Icons.account_balance_wallet,
  'park': Icons.park,
  'redeem': Icons.redeem,
  'sentiment_very_satisfied': Icons.sentiment_very_satisfied,
};

const Map<String, IconData> _iconMap = {..._iconsA, ..._iconsB};

IconData _getIcon(String name) => _iconMap[name] ?? AppIcons.getIconData(name);

Color _getColor(String hex) {
  final buffer = StringBuffer();
  if (hex.length == 6 || hex.length == 7) buffer.write('ff');
  buffer.write(hex.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}

enum _TemplateFilter {
  all('الكل', Icons.apps_rounded),
  afterPrayer('مرتبط بالصلاة', Icons.mosque_rounded),
  measurable('بهدف كمي', Icons.track_changes_rounded),
  periodic('أسبوعي وشهري', Icons.event_repeat_rounded);

  const _TemplateFilter(this.label, this.icon);
  final String label;
  final IconData icon;
}

class _TemplatesSheetState extends State<TemplatesSheet> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedCategoryIndex = 0;
  _TemplateFilter _activeFilter = _TemplateFilter.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  IconData _getCategoryIcon(String name) {
    switch (name) {
      case 'العبادات والأذكار':
        return Icons.mosque_rounded;
      case 'تطوير الذات':
        return Icons.auto_stories_rounded;
      case 'الهدوء الرقمي والنوم':
        return Icons.bedtime_rounded;
      case 'الصحة والرياضة':
        return Icons.fitness_center_rounded;
      case 'المال والصدقة':
        return Icons.volunteer_activism_rounded;
      case 'حمية غذائية ونظام غذائي':
        return Icons.restaurant_rounded;
      case 'العلاقات':
        return Icons.diversity_1_rounded;
      case 'العناية بالصحة والجسد':
        return Icons.spa_rounded;
      case 'ترك عادات سيئة':
        return Icons.do_not_disturb_on_rounded;
      case 'المنزل':
        return Icons.cottage_rounded;
      case 'نمط حياة':
        return Icons.wb_sunny_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  Color _getCategoryColor(String name) {
    switch (name) {
      case 'العبادات والأذكار':
        return const Color(0xFF10B981);
      case 'تطوير الذات':
        return const Color(0xFF6366F1);
      case 'الهدوء الرقمي والنوم':
        return const Color(0xFF4F46E5);
      case 'الصحة والرياضة':
        return const Color(0xFFF59E0B);
      case 'المال والصدقة':
        return const Color(0xFF059669);
      case 'حمية غذائية ونظام غذائي':
        return const Color(0xFF84CC16);
      case 'العلاقات':
        return const Color(0xFFEC4899);
      case 'العناية بالصحة والجسد':
        return const Color(0xFF06B6D4);
      case 'ترك عادات سيئة':
        return const Color(0xFFEF4444);
      case 'المنزل':
        return const Color(0xFF8B5CF6);
      case 'نمط حياة':
        return const Color(0xFF3B82F6);
      default:
        return const Color(0xFF64748B);
    }
  }

  bool _matchesFilter(ActivityTemplate t) {
    switch (_activeFilter) {
      case _TemplateFilter.all:
        return true;
      case _TemplateFilter.afterPrayer:
        return t.linkedPrayer != null;
      case _TemplateFilter.measurable:
        return t.isMeasurable;
      case _TemplateFilter.periodic:
        return t.repetition == ActivityRepetition.weekly ||
            t.repetition == ActivityRepetition.monthly;
    }
  }

  List<ActivityTemplate> _getFilteredTemplates() {
    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      final results = <ActivityTemplate>[];
      for (final cat in TemplatesSheet._categories) {
        final catName = (cat['name'] as String).toLowerCase();
        final list = cat['templates'] as List<ActivityTemplate>;
        for (final t in list) {
          final matchTitle = t.title.toLowerCase().contains(query);
          final matchDesc =
              t.description?.toLowerCase().contains(query) ?? false;
          final matchCat = catName.contains(query);
          if ((matchTitle || matchDesc || matchCat) && _matchesFilter(t)) {
            results.add(t);
          }
        }
      }
      return results;
    }

    if (_activeFilter != _TemplateFilter.all) {
      final category = TemplatesSheet._categories[_selectedCategoryIndex];
      final list = category['templates'] as List<ActivityTemplate>;
      final inCat = list.where(_matchesFilter).toList();
      if (inCat.isNotEmpty) return inCat;
      // Fallback across all categories if current category has none for this filter
      return [
        for (final cat in TemplatesSheet._categories)
          ...(cat['templates'] as List<ActivityTemplate>).where(_matchesFilter),
      ];
    }

    final category = TemplatesSheet._categories[_selectedCategoryIndex];
    return category['templates'] as List<ActivityTemplate>;
  }

  Widget _buildBadge(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 3),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryBadge(ActivityTemplate t, ColorScheme colorScheme) {
    if (t.linkedPrayer != null) {
      return _buildBadge(
        'بعد ${t.linkedPrayer!.arabicName}',
        Icons.mosque_rounded,
        colorScheme.primary,
      );
    }
    if (t.repetition == ActivityRepetition.weekly) {
      return _buildBadge(
        'أسبوعي',
        Icons.event_repeat_rounded,
        const Color(0xFF8B5CF6),
      );
    }
    if (t.repetition == ActivityRepetition.monthly) {
      return _buildBadge(
        'شهري',
        Icons.calendar_month_rounded,
        const Color(0xFF0EA5E9),
      );
    }
    if (t.isMeasurable && t.targetGoal != null) {
      return _buildBadge(
        '${t.targetGoal!.toInt()} ${t.goalUnit ?? ''}',
        Icons.track_changes_rounded,
        Colors.amber.shade700,
      );
    }
    return _buildBadge(
      'مهمة حرة',
      Icons.star_outline_rounded,
      colorScheme.secondary,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final isSearching = _searchController.text.trim().isNotEmpty;
    final templates = _getFilteredTemplates();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:
                            colorScheme.primaryContainer.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'قوالب الأنشطة الجاهزة',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'اختر قالباً لبدء رحلتك بسهولة أو عدّل عليه',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // Search bar
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'ابحث عن ورد، سنة، عمل عميق، صدقة، نوم...',
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color:
                          colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                    ),
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.5),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // Smart Filter Pills
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _TemplateFilter.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 7),
                  itemBuilder: (context, idx) {
                    final filter = _TemplateFilter.values[idx];
                    final selected = _activeFilter == filter;
                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _activeFilter = filter);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? colorScheme.primary.withValues(alpha: 0.14)
                              : colorScheme.surfaceContainerHighest
                                  .withValues(alpha: 0.42),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected
                                ? colorScheme.primary.withValues(alpha: 0.45)
                                : Colors.transparent,
                            width: 0.9,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              filter.icon,
                              size: 14,
                              color: selected
                                  ? colorScheme.primary
                                  : colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              filter.label,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: selected
                                    ? colorScheme.primary
                                    : colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Horizontal Category Chips (when not searching)
              if (!isSearching)
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 8),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: List.generate(
                        TemplatesSheet._categories.length,
                        (index) {
                          final cat = TemplatesSheet._categories[index];
                          final name = cat['name'] as String;
                          final list =
                              cat['templates'] as List<ActivityTemplate>;
                          final isSelected = _selectedCategoryIndex == index;
                          final catColor = _getCategoryColor(name);

                          return Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: InkWell(
                              onTap: () {
                                HapticFeedback.selectionClick();
                                setState(() {
                                  _selectedCategoryIndex = index;
                                });
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? colorScheme.primary
                                      : colorScheme.surfaceContainerHighest
                                          .withValues(alpha: 0.6),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isSelected
                                        ? colorScheme.primary
                                        : colorScheme.outlineVariant
                                            .withValues(alpha: 0.5),
                                    width: isSelected ? 1.5 : 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _getCategoryIcon(name),
                                      size: 16,
                                      color: isSelected
                                          ? colorScheme.onPrimary
                                          : catColor,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      name,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.w600,
                                        color: isSelected
                                            ? colorScheme.onPrimary
                                            : colorScheme.onSurface,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? colorScheme.onPrimary
                                                .withValues(alpha: 0.25)
                                            : colorScheme
                                                .surfaceContainerHighest,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        '${list.length}',
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                          color: isSelected
                                              ? colorScheme.onPrimary
                                              : colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

              const Divider(height: 1),

              // Templates Grid
              Expanded(
                child: templates.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 48,
                              color: colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'لا توجد قوالب مطابقة للبحث',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 162,
                        ),
                        itemCount: templates.length,
                        itemBuilder: (context, index) {
                          final t = templates[index];
                          final iconColor = _getColor(t.colorHex);
                          final cardBg = theme.cardTheme.color ??
                              (isDark ? const Color(0xFF111B2E) : Colors.white);

                          return Container(
                            decoration: BoxDecoration(
                              color: cardBg,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: colorScheme.onSurface
                                    .withValues(alpha: isDark ? 0.08 : 0.07),
                                width: 0.8,
                              ),
                              boxShadow: isDark
                                  ? null
                                  : [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.025),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                            ),
                            child: InkWell(
                              onTap: () {
                                HapticFeedback.selectionClick();
                                Navigator.pop(context, t);
                              },
                              borderRadius: BorderRadius.circular(18),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color:
                                            iconColor.withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        _getIcon(t.iconName),
                                        color: iconColor,
                                        size: 20,
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Text(
                                          t.title,
                                          style: theme.textTheme.titleSmall
                                              ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 12.5,
                                          ),
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        if (t.description != null &&
                                            t.description!.isNotEmpty) ...[
                                          const SizedBox(height: 2),
                                          Text(
                                            t.description!,
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: colorScheme.onSurface
                                                  .withValues(alpha: 0.56),
                                            ),
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ],
                                    ),
                                    _buildPrimaryBadge(t, colorScheme),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 3.5),
                                      decoration: BoxDecoration(
                                        color: colorScheme.primary
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.add_rounded,
                                            size: 14,
                                            color: colorScheme.primary,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            'إضافة',
                                            style: TextStyle(
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w700,
                                              color: colorScheme.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
