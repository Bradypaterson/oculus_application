/// The PDF's built-in font only has Western European letters. Phones type curly
/// quotes and long dashes by themselves, so those are swapped for plain ones;
/// anything else it can't draw becomes "?" instead of breaking the PDF.
String pdfText(String text) {
  const swaps = {
    '\u2018': "'", '\u2019': "'", '\u201A': "'", '\u2032': "'", //
    '\u201C': '"', '\u201D': '"', '\u201E': '"', '\u2033': '"',
    '\u2010': '-', '\u2011': '-', '\u2012': '-', '\u2013': '-',
    '\u2014': '-', '\u2212': '-', '\u2026': '...', '\u2022': '-',
    '\u00A0': ' ', '\u2009': ' ', '\u202F': ' ', '\t': '    ', '\r': '',
    '\u200B': '', '\u200D': '', '\uFE0F': '',
  };
  final out = StringBuffer();
  for (final rune in text.runes) {
    final c = String.fromCharCode(rune);
    final swap = swaps[c];
    if (swap != null) {
      out.write(swap);
    } else if (c == '\n' ||
        (rune >= 0x20 && rune < 0x7F) ||
        (rune >= 0xA1 && rune <= 0xFF)) {
      out.write(c);
    } else {
      out.write('?');
    }
  }
  return out.toString();
}
