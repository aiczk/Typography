using System;
using System.Collections.Generic;

namespace Typography.Editor.Core
{
    public readonly struct ElementInfo
    {
        public readonly int Codepoint;
        public readonly int WordIdx;

        public ElementInfo(int codepoint, int wordIdx)
        {
            Codepoint = codepoint;
            WordIdx = wordIdx;
        }
    }

    public sealed class ParsedLine
    {
        public readonly List<ElementInfo> Elements;
        public readonly int WordCount;

        public ParsedLine(List<ElementInfo> elements, int wordCount)
        {
            Elements = elements;
            WordCount = wordCount;
        }
    }

    public sealed class ParsedText
    {
        public readonly List<ParsedLine> Lines;
        public readonly int ElementCount;

        public int LineCount => Lines.Count;

        public ParsedText(List<ParsedLine> lines, int elementCount)
        {
            Lines = lines;
            ElementCount = elementCount;
        }
    }

    public static class Tokenizer
    {
        public static ParsedText Parse(string text)
        {
            var lines = new List<ParsedLine>();
            if (string.IsNullOrEmpty(text))
                return new ParsedText(lines, 0);

            var elements = new List<ElementInfo>(Math.Min(text.Length, 255));
            var elementCount = 0;
            var wordIdx = 0;
            var previousWasWhitespace = true;
            var sawWord = false;
            for (var i = 0; i < text.Length; i++)
            {
                var c = text[i];
                if (c == '\r')
                    continue;
                if (c == '\n')
                {
                    lines.Add(new ParsedLine(elements, sawWord ? wordIdx + 1 : 0));
                    elements = new List<ElementInfo>();
                    wordIdx = 0;
                    previousWasWhitespace = true;
                    sawWord = false;
                    continue;
                }

                int codepoint;
                if (char.IsHighSurrogate(c) && i + 1 < text.Length && char.IsLowSurrogate(text[i + 1]))
                {
                    codepoint = char.ConvertToUtf32(c, text[i + 1]);
                    i++;
                }
                else if (char.IsControl(c) || char.IsSurrogate(c))
                {
                    continue;
                }
                else
                {
                    codepoint = c;
                }

                var isWhitespace = codepoint <= char.MaxValue && char.IsWhiteSpace((char)codepoint);
                if (!isWhitespace)
                {
                    if (previousWasWhitespace && sawWord)
                        wordIdx++;
                    sawWord = true;
                }
                elements.Add(new ElementInfo(codepoint, wordIdx));
                previousWasWhitespace = isWhitespace;
                elementCount++;
            }

            if (elements.Count > 0)
                lines.Add(new ParsedLine(elements, sawWord ? wordIdx + 1 : 0));
            return new ParsedText(lines, elementCount);
        }
    }
}
