#ifndef TYPOGRAPHY_TEXT_GROUP_INCLUDED
#define TYPOGRAPHY_TEXT_GROUP_INCLUDED

struct TextGroupUnit
{
    int index;
    uint count;
};

struct TextGroupPivots
{
    float3 character_pivot;
    float3 word_pivot;
    float3 line_pivot;
    float3 text_pivot;
};

inline TextGroupUnit resolve_text_group_unit(
    int group_by,
    int char_index, uint char_count,
    int word_index, uint word_count,
    int line_index, uint line_count)
{
    TextGroupUnit unit;
    if (group_by == TEXT_GROUP_TEXT)
    {
        unit.index = 0;
        unit.count = 1u;
    }
    else if (group_by == TEXT_GROUP_WORD)
    {
        unit.index = word_index;
        unit.count = max(word_count, 1u);
    }
    else if (group_by == TEXT_GROUP_LINE)
    {
        unit.index = line_index;
        unit.count = max(line_count, 1u);
    }
    else
    {
        unit.index = char_index;
        unit.count = char_count;
    }
    return unit;
}

inline float3 resolve_text_group_pivot(int group_by, TextGroupPivots pivots)
{
    if (group_by == TEXT_GROUP_WORD)
        return pivots.word_pivot;
    if (group_by == TEXT_GROUP_LINE)
        return pivots.line_pivot;
    if (group_by == TEXT_GROUP_TEXT)
        return pivots.text_pivot;
    return pivots.character_pivot;
}

inline uint text_group_mask(int group_by)
{
    if (group_by == TEXT_GROUP_WORD)
        return 1u << TEXT_GROUP_WORD;
    if (group_by == TEXT_GROUP_LINE)
        return 1u << TEXT_GROUP_LINE;
    if (group_by == TEXT_GROUP_TEXT)
        return 1u << TEXT_GROUP_TEXT;
    return 1u << TEXT_GROUP_CHARACTER;
}

inline bool text_group_mask_contains(uint mask, int group_by)
{
    return (mask & text_group_mask(group_by)) != 0u;
}

#endif
