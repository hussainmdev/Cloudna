import 'package:cloudna/core/enums/app_text_direction.dart';

class BidiUtil {
  /// Returns [AppTextDirection.rtl] or [AppTextDirection.ltr] based on
  /// the FIRST strong directional character in [text].
  ///
  /// Returns [AppTextDirection.neutral] if text is empty or purely neutral (e.g., numbers/symbols).
  static AppTextDirection detectFirstStrongDirection(String text) {
    for (final rune in text.runes) {
      // 1. Check for RTL scripts (Arabic, Hebrew, Syriac, Thaana, Presentation Forms)
      if ((rune >= 0x0590 && rune <= 0x08FF) ||
          (rune >= 0xFB1D && rune <= 0xFDFF) ||
          (rune >= 0xFE70 && rune <= 0xFEFF) ||
          (rune >= 0x10800 && rune <= 0x10FFF) ||
          (rune >= 0x1E800 && rune <= 0x1E95F) ||
          rune == 0x200F || // RLM
          rune == 0x061C) {
        // ALM
        return AppTextDirection.rtl;
      }

      // 2. Check for LTR scripts (Latin, Greek, Cyrillic, CJK, Devanagari, etc.)
      // Skips neutral ASCII: control codes (0-31), space/punctuation (32-64), brackets (91-96), symbols (123-127)
      if ((rune >= 0x0041 && rune <= 0x005A) || // A-Z
          (rune >= 0x0061 && rune <= 0x007A) || // a-z
          (rune >= 0x00C0 && rune <= 0x02AF) || // Latin extensions
          (rune >= 0x0370 && rune <= 0x052F) || // Greek, Cyrillic
          (rune >= 0x0900 &&
              rune <= 0x1FFF) || // Devanagari, Bengali, Tamil, Thai, etc.
          (rune >= 0x2C00 && rune <= 0x2DFF) || // Georgian, Ethiopic
          (rune >= 0x3000 &&
              rune <= 0xD7FF) || // CJK, Hiragana, Katakana, Hangul
          rune == 0x200E) {
        // LRM
        return AppTextDirection.ltr;
      }

      // Everything else (spaces, digits, punctuation, emoji) is treated as NEUTRAL and skipped!
    }

    return AppTextDirection.neutral;
  }
}
