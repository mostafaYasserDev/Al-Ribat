import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

enum ProjectTemplateCategory {
  all('الكل', Icons.apps_rounded),
  faithAndKnowledge('إيماني وعلمي', Icons.mosque_rounded),
  techAndWork('تقني ومهني', Icons.work_outline_rounded),
  lifeAndWellness('حياة وعافية', Icons.spa_rounded);

  const ProjectTemplateCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

class ProjectTemplateSelection {
  const ProjectTemplateSelection({
    required this.title,
    required this.description,
    required this.colorHex,
    required this.iconName,
    required this.groups,
  });

  final String title;
  final String description;
  final String colorHex;
  final String iconName;
  final Map<String, List<String>> groups;
}

class ProjectStarterTemplate {
  final String title;
  final String description;
  final String colorHex;
  final String iconName;
  final ProjectTemplateCategory category;
  final Map<String, List<String>> groups;

  const ProjectStarterTemplate({
    required this.title,
    required this.description,
    required this.colorHex,
    required this.iconName,
    required this.category,
    required this.groups,
  });

  int get totalTasksCount =>
      groups.values.fold<int>(0, (sum, items) => sum + items.length);

  static String localizedCategoryLabel(
    AppLocalizations l10n,
    ProjectTemplateCategory cat,
  ) =>
      switch (cat) {
        ProjectTemplateCategory.all => l10n.projTplCatAll,
        ProjectTemplateCategory.faithAndKnowledge => l10n.projTplCatFaith,
        ProjectTemplateCategory.techAndWork => l10n.projTplCatTech,
        ProjectTemplateCategory.lifeAndWellness => l10n.projTplCatLife,
      };

  static List<ProjectStarterTemplate> localizedTemplates(
          AppLocalizations l10n) =>
      [
        ProjectStarterTemplate(
          title: l10n.pt1Title,
          description: l10n.pt1Desc,
          colorHex: '#2E7D32',
          iconName: 'menu_book',
          category: ProjectTemplateCategory.faithAndKnowledge,
          groups: {
            l10n.pt1G1: [l10n.pt1G1T1, l10n.pt1G1T2, l10n.pt1G1T3],
            l10n.pt1G2: [l10n.pt1G2T1, l10n.pt1G2T2],
            l10n.pt1G3: [l10n.pt1G3T1, l10n.pt1G3T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt2Title,
          description: l10n.pt2Desc,
          colorHex: '#3F51B5',
          iconName: 'code',
          category: ProjectTemplateCategory.techAndWork,
          groups: {
            l10n.pt2G1: [l10n.pt2G1T1, l10n.pt2G1T2],
            l10n.pt2G2: [l10n.pt2G2T1, l10n.pt2G2T2],
            l10n.pt2G3: [l10n.pt2G3T1, l10n.pt2G3T2, l10n.pt2G3T3],
            l10n.pt2G4: [l10n.pt2G4T1, l10n.pt2G4T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt3Title,
          description: l10n.pt3Desc,
          colorHex: '#E65100',
          iconName: 'auto_stories',
          category: ProjectTemplateCategory.faithAndKnowledge,
          groups: {
            l10n.pt3G1: [l10n.pt3G1T1, l10n.pt3G1T2],
            l10n.pt3G2: [l10n.pt3G2T1, l10n.pt3G2T2],
            l10n.pt3G3: [l10n.pt3G3T1],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt4Title,
          description: l10n.pt4Desc,
          colorHex: '#00897B',
          iconName: 'translate',
          category: ProjectTemplateCategory.faithAndKnowledge,
          groups: {
            l10n.pt4G1: [l10n.pt4G1T1, l10n.pt4G1T2],
            l10n.pt4G2: [l10n.pt4G2T1, l10n.pt4G2T2],
            l10n.pt4G3: [l10n.pt4G3T1, l10n.pt4G3T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt5Title,
          description: l10n.pt5Desc,
          colorHex: '#5E35B1',
          iconName: 'work',
          category: ProjectTemplateCategory.techAndWork,
          groups: {
            l10n.pt5G1: [l10n.pt5G1T1, l10n.pt5G1T2],
            l10n.pt5G2: [l10n.pt5G2T1, l10n.pt5G2T2],
            l10n.pt5G3: [l10n.pt5G3T1, l10n.pt5G3T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt6Title,
          description: l10n.pt6Desc,
          colorHex: '#00A86B',
          iconName: 'mosque',
          category: ProjectTemplateCategory.faithAndKnowledge,
          groups: {
            l10n.pt6G1: [l10n.pt6G1T1, l10n.pt6G1T2],
            l10n.pt6G2: [l10n.pt6G2T1, l10n.pt6G2T2],
            l10n.pt6G3: [l10n.pt6G3T1, l10n.pt6G3T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt7Title,
          description: l10n.pt7Desc,
          colorHex: '#D81B60',
          iconName: 'fitness_center',
          category: ProjectTemplateCategory.lifeAndWellness,
          groups: {
            l10n.pt7G1: [l10n.pt7G1T1, l10n.pt7G1T2],
            l10n.pt7G2: [l10n.pt7G2T1, l10n.pt7G2T2],
            l10n.pt7G3: [l10n.pt7G3T1, l10n.pt7G3T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt8Title,
          description: l10n.pt8Desc,
          colorHex: '#1976D2',
          iconName: 'school',
          category: ProjectTemplateCategory.techAndWork,
          groups: {
            l10n.pt8G1: [l10n.pt8G1T1, l10n.pt8G1T2],
            l10n.pt8G2: [l10n.pt8G2T1, l10n.pt8G2T2],
            l10n.pt8G3: [l10n.pt8G3T1, l10n.pt8G3T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt9Title,
          description: l10n.pt9Desc,
          colorHex: '#F9A825',
          iconName: 'account_balance_wallet',
          category: ProjectTemplateCategory.lifeAndWellness,
          groups: {
            l10n.pt9G1: [l10n.pt9G1T1, l10n.pt9G1T2],
            l10n.pt9G2: [l10n.pt9G2T1, l10n.pt9G2T2],
            l10n.pt9G3: [l10n.pt9G3T1, l10n.pt9G3T2],
          },
        ),
        ProjectStarterTemplate(
          title: l10n.pt10Title,
          description: l10n.pt10Desc,
          colorHex: '#6D4C41',
          iconName: 'home',
          category: ProjectTemplateCategory.lifeAndWellness,
          groups: {
            l10n.pt10G1: [l10n.pt10G1T1, l10n.pt10G1T2],
            l10n.pt10G2: [l10n.pt10G2T1, l10n.pt10G2T2],
            l10n.pt10G3: [l10n.pt10G3T1, l10n.pt10G3T2],
          },
        ),
      ];

  static const List<ProjectStarterTemplate> templates = [
    ProjectStarterTemplate(
      title: 'ختمة وتدبر القرآن',
      description: 'محطات إنجاز لحفظ ومراجعة وتدبر أجزاء من القرآن الكريم',
      colorHex: '#2E7D32',
      iconName: 'menu_book',
      category: ProjectTemplateCategory.faithAndKnowledge,
      groups: {
        'الحفظ والمراجعة': [
          'حفظ أول 5 أجزاء بإتقان',
          'مراجعة وتثبيت المحفوظ يومياً',
          'تسميع ربع حزب يومياً',
        ],
        'التفسير والتدبر': [
          'قراءة تفسير السور المقررة',
          'تدوين فوائد وتأملات أسبوعية',
        ],
        'الورد اليومي': [
          'تلاوة جزء يومياً بترتيل',
          'الاستماع لقارئ متقن لتصحيح التلاوة',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'بناء وتطوير تطبيق',
      description: 'مراحل بناء التطبيق من التخطيط والتصميم حتى الإطلاق',
      colorHex: '#3F51B5',
      iconName: 'code',
      category: ProjectTemplateCategory.techAndWork,
      groups: {
        'التخطيط والهيكلة': [
          'تحديد المتطلبات وهيكل البيانات',
          'تقسيم المهام إلى إصدارات مرحلية',
        ],
        'التصميم وتجربة المستخدم': [
          'تصميم هوية التطبيق والأيقونة',
          'رسم مسارات الشاشات الأساسية',
        ],
        'التطوير والاختبار': [
          'بناء شاشات واجهة المستخدم',
          'ربط المنطق البرمجي وقاعدة البيانات',
          'كتابة الاختبارات ومعالجة الأخطاء',
        ],
        'الإطلاق والتسويق': [
          'تجهيز لقطات الشاشة ووصف المتجر',
          'نشر النسخة الأولى وجمع الملاحظات',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'مشروع القراءة والثقافة',
      description: 'خطة عملية لقراءة كتب نافعة وتلخيصها وتطبيق فوائدها',
      colorHex: '#E65100',
      iconName: 'auto_stories',
      category: ProjectTemplateCategory.faithAndKnowledge,
      groups: {
        'قائمة الكتب': [
          'اختيار 3 كتب في السيرة والفكر والإدارة',
          'تحديد ورد قراءة 15 صفحة يومياً',
        ],
        'القراءة والتلخيص': [
          'تلخيص أهم 10 أفكار من كل كتاب',
          'حفظ الاقتباسات المميزة في التأملات',
        ],
        'التطبيق العملي': [
          'تطبيق عادة واحدة مستفادة كل أسبوع',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'إتقان لغة جديدة',
      description: 'مسار متوازن للمفردات والاستماع والقواعد والمحادثة',
      colorHex: '#00897B',
      iconName: 'translate',
      category: ProjectTemplateCategory.faithAndKnowledge,
      groups: {
        'المفردات والاستماع': [
          'حفظ 15 كلمة جديدة يومياً مع السياق',
          'الاستماع لبودكاست تعليمي 20 دقيقة',
        ],
        'القواعد والممارسة': [
          'إتمام درس قواعد وتطبيق أمثلته',
          'كتابة فقرة قصيرة يومياً باللغة',
        ],
        'المحادثة والقراءة': [
          'قراءة مقال مبسط أسبوعياً',
          'ممارسة التحدث بصوت مرتفع 10 دقائق',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'إطلاق متجر أو مشروع تجاري',
      description: 'خطوات تأسيس مشروع تجاري من دراسة السوق حتى أول مبيعات',
      colorHex: '#7C3AED',
      iconName: 'work',
      category: ProjectTemplateCategory.techAndWork,
      groups: {
        'دراسة السوق والمنتج': [
          'تحديد الفئة المستهدفة والمشكلة',
          'اختيار الموردين وتسعير المنتجات',
        ],
        'الهوية والتجهيز': [
          'تصميم الشعار وتجهيز المتجر الإلكتروني',
          'إعداد طرق الدفع والشحن',
        ],
        'التسويق والمبيعات': [
          'خطة المحتوى والإطلاق الأول',
          'متابعة أول 10 عملاء وتحسين التجربة',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'الاستعداد لموسم طاعة / رمضان',
      description: 'خطة شاملة لتهيئة القلب والقرآن والقيام والصدقات',
      colorHex: '#10B981',
      iconName: 'mosque',
      category: ProjectTemplateCategory.faithAndKnowledge,
      groups: {
        'تهيئة القلب والورد': [
          'تحديد عدد الختمات المستهدفة',
          'ترتيب أذكار الصباح والمساء والسنن',
        ],
        'الصيام والقيام': [
          'صيام الإثنين والخميس للتهيئة',
          'تخصيص ورد ثابت لقيام الليل',
        ],
        'الصدقة والأسرة': [
          'تخصيص ميزانية الصدقات وإفطار الصائمين',
          'جلسة أسرية أسبوعية للتدبر',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'رحلة اللياقة وبناء الجسم',
      description: 'برنامج متكامل للتمارين والتغذية والنوم الصحي',
      colorHex: '#EF4444',
      iconName: 'fitness_center',
      category: ProjectTemplateCategory.lifeAndWellness,
      groups: {
        'خطة التمارين': [
          'أداء 4 حصص تمرين أسبوعياً',
          'تحقيق 8000 خطوة يومياً',
        ],
        'التغذية والماء': [
          'شرب 8 أكواب ماء يومياً',
          'تجهيز وجبات متوازنة وتقليل السكر',
        ],
        'النوم والاستشفاء': [
          'النوم 7 ساعات مبكراً يومياً',
          'تمارين إطالة 10 دقائق بعد التمرين',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'التفوق الدراسي واجتياز اختبار',
      description: 'تنظيم المصادر وجدول المذاكرة وحل النماذج بتركيز',
      colorHex: '#0EA5E9',
      iconName: 'school',
      category: ProjectTemplateCategory.faithAndKnowledge,
      groups: {
        'تجميع المصادر': [
          'حصر المنهج والملخصات المعتمدة',
          'تحديد نقاط القوة والضعف في المواد',
        ],
        'جدول المذاكرة': [
          'جلسات تركيز 45 دقيقة يومياً',
          'تلخيص كل فصل بخريطة ذهنية',
        ],
        'المراجعة والنماذج': [
          'حل 3 نماذج اختبارات سابقة',
          'مراجعة الأخطاء الشائعة قبل الاختبار',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'تنظيم الشؤون المالية والادخار',
      description: 'ضبط الميزانية وسداد الالتزامات وبناء صندوق الطوارئ',
      colorHex: '#059669',
      iconName: 'savings',
      category: ProjectTemplateCategory.lifeAndWellness,
      groups: {
        'حصر الالتزامات': [
          'تسجيل الدخل والمصروفات الثابتة',
          'إلغاء الاشتراكات غير الضرورية',
        ],
        'الميزانية والادخار': [
          'تخصيص نسبة ادخار شهرية ثابتة',
          'بناء صندوق طوارئ يكفي 3 أشهر',
        ],
        'الصدقة وتنمية الدخل': [
          'تخصيص صدقة شهرية منتظمة',
          'تطوير مصدر دخل إضافي أو مهارة',
        ],
      },
    ),
    ProjectStarterTemplate(
      title: 'ترتيب وتجديد المنزل',
      description: 'خطة عملية للفرز والتخلص من الزوائد وتنظيم الغرف',
      colorHex: '#8B5CF6',
      iconName: 'cottage',
      category: ProjectTemplateCategory.lifeAndWellness,
      groups: {
        'الفرز والتخفيف': [
          'فرز الملابس والتبرع بما لا يُستخدم',
          'التخلص من الأوراق والأدوات التالفة',
        ],
        'التنظيم والتخزين': [
          'ترتيب المكتب ومكان العمل والدراسة',
          'تنظيم الخزائن والمطبخ بصناديق واضحة',
        ],
        'الصيانة والتحسين': [
          'إصلاح الأعطال البسيطة في المنزل',
          'إضافة لمسة جمالية وإضاءة مريحة',
        ],
      },
    ),
  ];
}
