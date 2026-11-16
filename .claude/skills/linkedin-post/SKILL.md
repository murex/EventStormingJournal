---
name: linkedin-post
description: Writes a LinkedIn post promoting an Event Storming Journal blog post. Use when the user asks for a LinkedIn post, social post, or promotion for a post in _posts/, e.g. "promote this post on LinkedIn".
argument-hint: <post path> [audience] [goal] [voice] [profile] [language] [voice example URL]
---

# LinkedIn post

## Parameters

| Parameter | Options |
| --- | --- |
| Post path | a file in `_posts/` |
| Audience | developers \| tech leads \| agile coaches \| CTOs, CPOs, CPTOs \| other |
| Goal | blog visits \| newsletter signups \| book readers \| comments |
| Voice | I \| we |
| Profile | Philippe's \| Matthieu's |
| Language | English \| French |
| Voice example | a URL (e.g. https://philippe.bourgau.net) \| none |

Take parameters from the arguments or the conversation. Ask for any that are missing in one AskUserQuestion call.

## Prompt

Write a LinkedIn post promoting <post path>.

Audience: <audience>.
Goal: <goal>.
Voice: <voice>, posted from <profile> profile, in <language>.

Constraints that never change:
- No clickbait. The post must give real value even if nobody clicks.
- 20 lines max.
- Start from the post's bold sentences and `variations`. Match the voice of <voice example>.

Search the web for current LinkedIn best practices: hooks, links, hashtags, formats. Prefer LinkedIn's own statements
over vendor blogs, and flag weak evidence.

Give me 3 versions with different hooks, then list the guidelines you applied and their sources.
