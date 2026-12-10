abstract class EmailSynthesizer {
  static String synthesizeEmail(String userTag) {
    return '${userTag.toLowerCase()}@users.cloudna.space';
  }
}
