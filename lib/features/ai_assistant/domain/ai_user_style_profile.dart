enum AiTonePreference {
  auto,
  gentle,
  balanced,
  firm,
}

enum AiVerbosity {
  concise,
  normal,
  detailed,
}

/// Local, inspectable, user-editable communication style memory for RibatAI.
///
/// Stores ONLY communication preferences (never raw reflection text).
class AiUserStyleProfile {
  const AiUserStyleProfile({
    this.tonePreference = AiTonePreference.balanced,
    this.verbosity = AiVerbosity.normal,
    this.learnedPreferences = const [],
  });

  static const int maxLearnedPreferences = 8;
  static const int maxPreferenceLength = 120;

  final AiTonePreference tonePreference;
  final AiVerbosity verbosity;
  final List<String> learnedPreferences;

  AiUserStyleProfile copyWith({
    AiTonePreference? tonePreference,
    AiVerbosity? verbosity,
    List<String>? learnedPreferences,
  }) {
    return AiUserStyleProfile(
      tonePreference: tonePreference ?? this.tonePreference,
      verbosity: verbosity ?? this.verbosity,
      learnedPreferences: learnedPreferences ?? this.learnedPreferences,
    );
  }

  /// Adds a short factual preference note while enforcing deduplication and
  /// the [maxLearnedPreferences] cap (keeping newest entries).
  AiUserStyleProfile addPreference(String rawNote) {
    final clean = rawNote.trim();
    if (clean.isEmpty) return this;
    final clipped = clean.length > maxPreferenceLength
        ? clean.substring(0, maxPreferenceLength)
        : clean;
    final lower = clipped.toLowerCase();
    final next = [
      for (final p in learnedPreferences)
        if (p.trim().toLowerCase() != lower) p,
      clipped,
    ];
    final trimmed = next.length > maxLearnedPreferences
        ? next.sublist(next.length - maxLearnedPreferences)
        : next;
    return copyWith(learnedPreferences: trimmed);
  }

  AiUserStyleProfile removePreferenceAt(int index) {
    if (index < 0 || index >= learnedPreferences.length) return this;
    final next = List<String>.from(learnedPreferences)..removeAt(index);
    return copyWith(learnedPreferences: next);
  }

  Map<String, dynamic> toJson() => {
        'tonePreference': tonePreference.name,
        'verbosity': verbosity.name,
        'learnedPreferences': learnedPreferences,
      };

  factory AiUserStyleProfile.fromJson(Map<String, dynamic> json) {
    final toneName = json['tonePreference'] as String?;
    final tone =
        AiTonePreference.values.where((e) => e.name == toneName).firstOrNull ??
            AiTonePreference.balanced;

    final verbName = json['verbosity'] as String?;
    final verbosity =
        AiVerbosity.values.where((e) => e.name == verbName).firstOrNull ??
            AiVerbosity.normal;

    final rawList = json['learnedPreferences'];
    final notes = <String>[];
    if (rawList is List) {
      for (final item in rawList) {
        if (item is! String) continue;
        final clean = item.trim();
        if (clean.isEmpty) continue;
        notes.add(
          clean.length > maxPreferenceLength
              ? clean.substring(0, maxPreferenceLength)
              : clean,
        );
        if (notes.length >= maxLearnedPreferences) break;
      }
    }

    return AiUserStyleProfile(
      tonePreference: tone,
      verbosity: verbosity,
      learnedPreferences: notes,
    );
  }
}
