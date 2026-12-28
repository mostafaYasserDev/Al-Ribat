import 'dart:convert';
import 'dart:io';

import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/projects/data/cloud_project_share_service.dart';
import 'package:al_ribat/features/projects/domain/project_models.dart';
import 'package:al_ribat/features/projects/data/project_share_codec.dart';
import 'package:al_ribat/features/projects/domain/project_share_package.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final sampleTaskDaily = ActivityItem(
    id: 'secret-id-123',
    title: 'حفظ صفحة جديدة',
    description: 'مع قراءة التفسير',
    projectName: 'ختمة القرآن',
    groupName: 'الحفظ',
    repetition: ActivityRepetition.daily,
    type: ActivityType.afterPrayer,
    linkedPrayer: PrayerPhase.fajr,
    notificationsEnabled: true,
    reminderHour: 5,
    reminderMinute: 30,
    isMeasurable: true,
    targetGoal: 1,
    goalUnit: 'صفحة',
    createdAt: DateTime(2026, 1, 1),
    history: const [ActivityRecord(date: '2026-01-02', progress: 1)],
    historyDates: const {'2026-01-02'},
    skippedDates: const {'2026-01-03'},
    orderIndex: 2,
    colorHex: '#2e7d32',
    iconName: 'menu_book',
  );

  final sampleTaskOnce = ActivityItem(
    id: 'secret-id-456',
    title: 'شراء مصحف الحفظ',
    projectName: 'ختمة القرآن',
    groupName: null,
    repetition: ActivityRepetition.once,
    targetDate: '2026-01-10',
    endDate: '2026-01-15',
    createdAt: DateTime(2026, 1, 1),
    historyDates: const {'2026-01-10'},
    orderIndex: 5,
  );

  group('ProjectSharePackage privacy & round-trip', () {
    test('strips personal history, reminders, ids, and fixed dates', () {
      final pkg = ProjectSharePackage.fromProject(
        projectName: 'ختمة القرآن',
        projectInfo: const ProjectDetailsInfo(
          description: 'خطة شهرية',
          iconName: 'menu_book',
          colorHex: '#2e7d32',
        ),
        groups: const [
          ProjectGroupInfo(name: 'الحفظ', description: 'الورد اليومي'),
        ],
        tasks: [sampleTaskDaily, sampleTaskOnce],
        authorName: 'مصطفى',
        note: 'بالتوفيق',
      );

      final rawJson = pkg.toJsonString();
      expect(rawJson.contains('secret-id-123'), isFalse);
      expect(rawJson.contains('historyDates'), isFalse);
      expect(rawJson.contains('skippedDates'), isFalse);
      expect(rawJson.contains('reminderHour'), isFalse);
      expect(rawJson.contains('notificationsEnabled'), isFalse);
      expect(rawJson.contains('2026-01-10'), isFalse);
      expect(rawJson.contains('2026-01-15'), isFalse);

      final decoded = ProjectShareCodec.decodeFromJsonString(rawJson);
      expect(decoded.projectName, 'ختمة القرآن');
      expect(decoded.authorName, 'مصطفى');
      expect(decoded.note, 'بالتوفيق');
      expect(decoded.colorHex, '#2E7D32');
      expect(decoded.groups.length, 1);
      expect(decoded.tasks.length, 2);

      // Once task receives installer's install date.
      final installedOnce = decoded.tasks[1].toActivityItem(
        id: 'new-local-id',
        projectName: 'ختمة القرآن',
        now: DateTime(2026, 12, 19),
        installDateStr: '2026-12-19',
      );
      expect(installedOnce.id, 'new-local-id');
      expect(installedOnce.targetDate, '2026-12-19');
      expect(installedOnce.history, isEmpty);
      expect(installedOnce.historyDates, isEmpty);
      expect(installedOnce.notificationsEnabled, isFalse);
    });

    test('round-trips compressed RIBAT-1 code', () async {
      final pkg = ProjectSharePackage.fromProject(
        projectName: 'تحدي الفجر',
        groups: const [ProjectGroupInfo(name: 'الصباح')],
        tasks: [sampleTaskDaily],
      );

      final code = ProjectShareCodec.encodeToCode(pkg);
      expect(code.startsWith(ProjectSharePackage.codePrefix), isTrue);

      final decoded = await ProjectShareCodec.decodeAny(code);
      expect(decoded.projectName, 'تحدي الفجر');
      expect(decoded.tasks.single.title, sampleTaskDaily.title);
      expect(decoded.tasks.single.linkedPrayer, PrayerPhase.fajr);
    });

    test('partial group filtering excludes unselected groups & general tasks',
        () {
      final pkg = ProjectSharePackage.fromProject(
        projectName: 'ختمة القرآن',
        groups: const [
          ProjectGroupInfo(name: 'الحفظ'),
          ProjectGroupInfo(name: 'المراجعة'),
        ],
        tasks: [sampleTaskDaily, sampleTaskOnce],
        includedGroups: const {'المراجعة'},
        includeGeneralTasks: false,
      );

      expect(pkg.groups.map((g) => g.name).toList(), ['المراجعة']);
      expect(pkg.tasks, isEmpty);
    });
  });

  group('ProjectShareCodec security hardening', () {
    test('rejects tampered checksum', () {
      final pkg = ProjectSharePackage.fromProject(
        projectName: 'مشروع آمن',
        groups: const [],
        tasks: [sampleTaskDaily],
      );
      final map = pkg.toJson();
      (map['project'] as Map<String, dynamic>)['name'] = 'مشروع معدّل';

      expect(
        () => ProjectShareCodec.decodeFromJsonString(jsonEncode(map)),
        throwsA(
          isA<ShareValidationException>().having(
            (e) => e.code,
            'code',
            ShareValidationErrorCode.corruptedChecksum,
          ),
        ),
      );
    });

    test('defeats gzip zip-bomb expanding beyond 512KB', () async {
      // Compress 700 KB of repeated spaces (compresses to ~700 bytes).
      final huge = List<int>.filled(700 * 1024, 0x20);
      final compressed = gzip.encode(huge);
      final b64 = base64UrlEncode(compressed).replaceAll('=', '');
      final code = '${ProjectSharePackage.codePrefix}$b64';
      expect(code.length, lessThan(ProjectSharePackage.maxCompressedCodeChars));

      await expectLater(
        () => ProjectShareCodec.decodeFromCode(code),
        throwsA(
          isA<ShareValidationException>().having(
            (e) => e.code,
            'code',
            ShareValidationErrorCode.payloadTooLarge,
          ),
        ),
      );
    });

    test('sanitizes control chars, bidi overrides, invalid colors/icons/days',
        () {
      final malicious = jsonEncode({
        'schemaVersion': 1,
        '__proto__': {'polluted': true},
        'project': {
          'name': 'مشروع\u202E\u0000تجريبي\nجديد',
          'iconName': '../../evil.sh',
          'colorHex': 'javascript:alert(1)',
          'groups': [],
        },
        'tasks': [
          {
            'title': 'مهمة\u0007\u202Dاختبار',
            'repetition': 'weekly',
            'repeatDays': [-5, 1, 3, 3, 7, 99],
            'type': 'invalidType',
            'linkedPrayer': 'notAPrayer',
            'isMeasurable': true,
            'targetGoal': -10,
            'historyDates': ['2026-01-01'],
            'notificationsEnabled': true,
          },
        ],
      });

      final pkg = ProjectShareCodec.decodeFromJsonString(malicious);
      expect(pkg.projectName.contains('\u202E'), isFalse);
      expect(pkg.projectName.contains('\u0000'), isFalse);
      expect(pkg.projectName.contains('\n'), isFalse);
      expect(pkg.iconName, isNull);
      expect(pkg.colorHex, isNull);

      final task = pkg.tasks.single;
      expect(task.title.contains('\u0007'), isFalse);
      expect(task.title.contains('\u202D'), isFalse);
      expect(task.repeatDays, [1, 3, 7]);
      expect(task.type, ActivityType.independent);
      expect(task.linkedPrayer, isNull);
      expect(task.isMeasurable, isFalse);
      expect(task.targetGoal, isNull);
    });

    test('rejects unsupported schema version and excessive task count', () {
      final badVersion = jsonEncode({
        'schemaVersion': 99,
        'project': {'name': 'X', 'groups': []},
        'tasks': [],
      });
      expect(
        () => ProjectShareCodec.decodeFromJsonString(badVersion),
        throwsA(
          isA<ShareValidationException>().having(
            (e) => e.code,
            'code',
            ShareValidationErrorCode.unsupportedVersion,
          ),
        ),
      );

      final tooManyTasks = jsonEncode({
        'schemaVersion': 1,
        'project': {'name': 'X', 'groups': []},
        'tasks': List.generate(201, (i) => {'title': 'T$i'}),
      });
      expect(
        () => ProjectShareCodec.decodeFromJsonString(tooManyTasks),
        throwsA(
          isA<ShareValidationException>().having(
            (e) => e.code,
            'code',
            ShareValidationErrorCode.tooManyTasks,
          ),
        ),
      );
    });

    test('prevents path traversal in exported filenames', () {
      final safe = ProjectShareCodec.sanitizeFileName('../../etc/passwd');
      expect(safe.contains('/'), isFalse);
      expect(safe.contains('\\'), isFalse);
      expect(safe.contains('..'), isFalse);
      expect(safe.endsWith('.ribat'), isTrue);
    });

    test('computes unique project names for copy conflict mode', () {
      final existing = {'ختمة القرآن', 'ختمة القرآن (2)'};
      expect(
        ProjectShareCodec.computeUniqueProjectName('ختمة القرآن', existing),
        'ختمة القرآن (3)',
      );
      expect(
        ProjectShareCodec.computeUniqueProjectName('خطة جديدة', existing),
        'خطة جديدة',
      );
    });

    test('formats Telegram/WhatsApp message and extracts code safely on paste',
        () async {
      final stableDate = DateTime.utc(2026, 12, 19);
      final pkg = ProjectSharePackage.fromProject(
        projectName: 'تحدي الفجر',
        groups: const [ProjectGroupInfo(name: 'الصباح')],
        tasks: [sampleTaskDaily],
        authorName: 'عمر أمين',
        note: 'ابدأ بخطوة صغيرة كل يوم',
        exportedAt: stableDate,
      );

      final code = ProjectShareCodec.encodeToCode(pkg);
      final message = ProjectShareCodec.formatShareMessage(
        package: pkg,
        code: code,
        headerLine: 'مشروع «تحدي الفجر» في تطبيق الرباط',
        authorLine: 'من إعداد: عمر أمين',
        statsLine: '1 مهام • 1 مجموعات',
        ctaLine: 'انسخ الرسالة والصقها داخل «استيراد مشروع»:',
      );

      expect(message.contains('```\n$code\n```'), isTrue);

      final decoded = await ProjectShareCodec.decodeAny(message);
      expect(decoded.projectName, 'تحدي الفجر');
      expect(decoded.authorName, 'عمر أمين');
      expect(decoded.tasks.single.title, sampleTaskDaily.title);
    });

    test('compact QR payload stays deterministic and smaller without meta', () {
      final stableDate = DateTime.utc(2026, 12, 19);
      final pkgShort = ProjectSharePackage.fromProject(
        projectName: 'تحدي الفجر',
        groups: const [ProjectGroupInfo(name: 'الصباح')],
        tasks: [sampleTaskDaily],
        authorName: 'عمر',
        note: 'ملاحظة قصيرة',
        exportedAt: stableDate,
      );
      final pkgLong = ProjectSharePackage.fromProject(
        projectName: 'تحدي الفجر',
        groups: const [ProjectGroupInfo(name: 'الصباح')],
        tasks: [sampleTaskDaily],
        authorName: 'عمر أمين',
        note: 'ملاحظة طويلة جداً جداً ' * 10,
        exportedAt: stableDate,
      );

      final qrShort =
          ProjectShareCodec.encodeToCode(pkgShort.withoutPersonalMeta());
      final qrLong =
          ProjectShareCodec.encodeToCode(pkgLong.withoutPersonalMeta());
      final fullLong = ProjectShareCodec.encodeToCode(pkgLong);

      expect(qrShort, equals(qrLong));
      expect(qrLong.length, lessThan(fullLong.length));
    });

    test('encodeCompactForQr produces smaller payload and decodes cleanly',
        () async {
      final stableDate = DateTime.utc(2026, 12, 19);
      final pkg = ProjectSharePackage.fromProject(
        projectName: 'مشروع القراءة',
        projectInfo: const ProjectDetailsInfo(
          description: 'خطة شهرية للقراءة والتلخيص',
          iconName: 'menu_book',
          colorHex: '#E65100',
        ),
        groups: const [ProjectGroupInfo(name: 'القراءة')],
        tasks: [
          sampleTaskDaily,
          ActivityItem(
            id: 't2',
            title: 'قراءة 20 صفحة',
            projectName: 'مشروع القراءة',
            groupName: 'القراءة',
            repetition: ActivityRepetition.daily,
            type: ActivityType.independent,
            orderIndex: 1,
            createdAt: stableDate,
          ),
        ],
        authorName: 'أحمد',
        note: 'بالتوفيق في هذه الخطة المباركة',
        exportedAt: stableDate,
      );

      final fullCode = ProjectShareCodec.encodeToCode(pkg);
      final compactQr = ProjectShareCodec.encodeCompactForQr(pkg);
      expect(compactQr.length, lessThan(fullCode.length));

      final decoded = await ProjectShareCodec.decodeAny(compactQr);
      expect(decoded.projectName, 'مشروع القراءة');
      expect(decoded.tasks.length, 2);
      expect(decoded.tasks[0].linkedPrayer, PrayerPhase.fajr);
      expect(decoded.tasks[1].repetition, ActivityRepetition.daily);
      expect(decoded.tasks[1].type, ActivityType.independent);
    });
  });

  group('Cloud short codes (Stage 2)', () {
    test('generates valid cryptographically random RBT-XXXXXX codes', () {
      for (var i = 0; i < 20; i++) {
        final code = CloudProjectShareService.generateShortCode();
        expect(ProjectShareCodec.isValidShortCode(code), isTrue);
        expect(code.length, 10);
      }
    });

    test('extracts normalized short code from Telegram/WhatsApp messages', () {
      const msg = '📌 مشروع ختمة القرآن\n```\nrbt-7x2k9m\n```';
      expect(ProjectShareCodec.extractShortCode(msg), 'RBT-7X2K9M');
      expect(ProjectShareCodec.isValidShortCode('RBT-0O1I23'), isFalse);
      expect(ProjectShareCodec.isValidShortCode('RBT-123'), isFalse);
      expect(ProjectShareCodec.extractShortCode('no code here'), isNull);
    });
  });
}
