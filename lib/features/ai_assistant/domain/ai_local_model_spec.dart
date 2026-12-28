enum ArabicQuality { acceptable, good, excellent }

class LocalModelSpec {
  const LocalModelSpec({
    required this.id,
    required this.displayName,
    required this.badge,
    required this.description,
    required this.sizeMb,
    required this.requiredRamMb,
    required this.arabicQuality,
    required this.speedNote,
    required this.fileName,
    required this.downloadUrl,
  });

  final String id;
  final String displayName;
  final String badge;
  final String description;
  final int sizeMb;
  final int requiredRamMb;
  final ArabicQuality arabicQuality;
  final String speedNote;
  final String fileName;
  final String downloadUrl;

  /// Single strong local model catalog (GGUF).
  /// Smaller models (<4B) were removed to guarantee high Arabic quality.
  static const List<LocalModelSpec> catalog = [
    LocalModelSpec(
      id: 'qwen3-4b-2507-q5',
      displayName: 'Qwen 3 4B Instruct (Q5)',
      badge: 'Smart',
      description: 'Qwen 3 4B Instruct quantized GGUF model.',
      sizeMb: 2756,
      requiredRamMb: 4500,
      arabicQuality: ArabicQuality.excellent,
      speedNote: 'Medium',
      fileName: 'Qwen3-4B-Instruct-2507-Q5_K_M.gguf',
      downloadUrl:
          'https://huggingface.co/unsloth/Qwen3-4B-Instruct-2507-GGUF/resolve/main/Qwen3-4B-Instruct-2507-Q5_K_M.gguf',
    ),
  ];
}
