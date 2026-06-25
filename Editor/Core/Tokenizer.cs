using System.Collections.Generic;

namespace Typography.Editor.Core
{
    public struct ElementInfo
    {
        public string Element;
        public int WordIdx;
    }

    // Codepoint-level extraction with manual surrogate-pair handling.
    // msdf-atlas-gen bakes glyphs per Unicode codepoint, so grapheme-cluster
    // aggregation (StringInfo) would create lookup keys the atlas can't satisfy.
    // System.Text.Rune is unavailable in Unity Mono, so we walk chars and pair
    // high+low surrogates manually.
    public static class Tokenizer
    {
        public static List<string> ExtractElements(string text)
        {
            var elements = new List<string>();
            if (string.IsNullOrEmpty(text)) return elements;
            for (var i = 0; i < text.Length; i++)
            {
                var c = text[i];
                if (char.IsHighSurrogate(c) && i + 1 < text.Length && char.IsLowSurrogate(text[i + 1]))
                {
                    elements.Add(text.Substring(i, 2));
                    i++;
                }
                else if (!char.IsControl(c) && !char.IsSurrogate(c))
                {
                    elements.Add(c.ToString());
                }
            }
            return elements;
        }

        public static List<string> ExtractUniqueElements(string text)
        {
            var seen = new HashSet<string>();
            var unique = new List<string>();
            foreach (var e in ExtractElements(text))
                if (seen.Add(e)) unique.Add(e);
            return unique;
        }

        public static int CountElementsInText(string text)
        {
            if (string.IsNullOrEmpty(text)) return 0;
            var n = 0;
            foreach (var line in text.Split('\n'))
                n += ExtractElements(line).Count;
            return n;
        }

        public static List<ElementInfo> ExtractElementsWithMetadata(string line)
        {
            var raw = ExtractElements(line);
            var infos = new List<ElementInfo>(raw.Count);

            var wordIdx = 0;
            var prevWasWhitespace = true;
            // sawWord (not infos.Count>0): leading whitespace must not bump the first real
            // word to index 1 — only whitespace->word transitions after word 0 advance.
            var sawWord = false;

            foreach (var e in raw)
            {
                var isWs = e.Length > 0 && char.IsWhiteSpace(e[0]);
                if (!isWs)
                {
                    if (prevWasWhitespace && sawWord) wordIdx++;
                    sawWord = true;
                }
                infos.Add(new ElementInfo { Element = e, WordIdx = wordIdx });
                prevWasWhitespace = isWs;
            }
            return infos;
        }
    }
}
