/// Audio utility functions
class AudioUtils {
  // Private constructor
  AudioUtils._();

  /// Convert seconds to formatted time string (mm:ss)
  static String formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Calculate audio level percentage (0.0 to 1.0)
  static double calculateAudioLevel(double sample, {double maxAmplitude = 32768}) {
    return (sample / maxAmplitude).clamp(0.0, 1.0);
  }

  /// Detect silence based on amplitude threshold
  static bool isSilence(double amplitude, {double threshold = 0.1}) {
    return amplitude < threshold;
  }

  /// Convert decibels to amplitude
  static double decibelToAmplitude(double decibel) {
    return (decibel / 20.0).clamp(0.0, 1.0);
  }

  /// Convert amplitude to decibels
  static double amplitudeToDecibel(double amplitude) {
    if (amplitude <= 0) return -160.0; // Minimum dB
    return 20.0 * (amplitude.clamp(0.0, 1.0));
  }

  /// Check if audio level is above speaking threshold
  static bool isSpeaking(double amplitude, {double threshold = 0.2}) {
    return amplitude > threshold;
  }

  /// Normalize audio samples
  static List<double> normalizeSamples(List<double> samples) {
    if (samples.isEmpty) return samples;

    final max = samples.reduce((a, b) => a.abs() > b.abs() ? a : b).abs();
    if (max == 0) return samples;

    return samples.map((sample) => sample / max).toList();
  }

  /// Calculate average amplitude from samples
  static double averageAmplitude(List<double> samples) {
    if (samples.isEmpty) return 0.0;

    final sum = samples.fold<double>(0.0, (sum, sample) => sum + sample.abs());
    return sum / samples.length;
  }
}
