---
name: slack-meeting-recap
model: sonnet
description: Translate meeting notes (Fellow / Otter / raw transcript / bullet list) into a Slack mrkdwn recap message. Trigger when user asks to "translate meeting notes to slack", "post meeting recap", "summarize sync to slack", or pastes Fellow/AI-generated meeting notes and wants to share them with the team.
---

# Slack Meeting Recap Template

## When to use

User has meeting notes (Fellow AI, Otter, manual bullets, transcript) and needs a Slack-ready recap for a team channel. Audience is the project team (assume context on jargon).

## Format (Slack mrkdwn)

```
*<Topic / project> - sync recap*

Attendees: @name1 @name2 @name3

*Question:* <one-line framing of what was being decided>

*Outcome:* <one-line result + key clarification>

*Decisions*
• <decision 1>
• <decision 2>
• <decision 3>

*Implementation note - needs <stakeholder> input* (only if there's a current open question)
• <thing surfaced during sync that needs confirmation BEFORE implementation, not later>

*Future concerns (FYI for <stakeholder>, in case considered for future)*
• <open concern 1 - what blocks it, what's missing>
• <open concern 2>

*Action items (mine)*
• <action 1 - concrete deliverable>
• <action 2>

cc: @name-not-in-attendees
```

## Current vs future concerns - the distinction

Three buckets of non-decisions, frequently mixed up:

| Bucket | Section | Trigger |
|---|---|---|
| Needs answer NOW (blocks impl) | *Implementation note - needs X input* | User says "ask product / confirm with X / not sure if okay" about scope-of-work |
| Hypothetical, no one is doing it | *Future concerns* | User says "if/when, in case they consider, no roadmap" |
| User is the owner | *Action items* | User says "I'll do X, follow up on Y" |

Misclassification trap: side-effects discovered DURING the sync ("we'll get this extra field in the webhook automatically") are *current concerns*, not *future*. They need a yes/no before shipping. Move them to *Implementation note* with one clear ask.

## Rules

- Slack mrkdwn: `*bold*` (single asterisks), `_italic_`, `•` bullets, no `**double**`. User must have "Format messages with markup" enabled in Slack Preferences -> Advanced.
- Single dash `-` separator, NOT em-dash `—` (user preference, see [[feedback_single_dash]]).
- Use `->` not `→` for arrows in plain text.
- Names: `@-mentions` for Slack-channel members. User typically fills handles themselves; leave `@name` placeholders if unknown.
- Audience assumed = project team. Don't expand jargon (V1/V2/UDocs/etc are fine).

## Section guidance

**Question + Outcome (problem-first framing)**: state the question that was resolved, then the answer. Avoids rehashing discussion.

**Decisions**: confirmed direction. No attribution unless dissent matters. Keep dissent OUT unless asking explicitly.

**Future concerns**: things flagged but not actioned. Frame as "FYI for product/stakeholder, in case considered for future" - signals open-ended, not blocking.

**Action items**: only the user's own. Concrete, deliverable-shaped. Drop "post minutes" if THIS message IS the minutes.

**cc:** people not in attendees but who should see it (raised the concern, owns adjacent area).

## Anti-patterns

- Don't include "post minutes" as an action item when the message itself is the minutes.
- Don't ask "Confirm with PM" if no PM confirmation needed - drop the action.
- Don't relitigate dissent in writing if it's already resolved. State outcome only.
- Don't carry forward constraints that no longer apply (e.g. "would need SDK upgrades + contract changes" if user explicitly said not required).
- Don't use full structure mirroring source notes (Summary/Decisions/Actions/Topics) - too long for Slack. TL;DR + decisions + actions is the right shape.

## Interview before drafting

Use [[grill-me]]-style questioning to nail down:
1. Audience (project team / wider eng / product)
2. TL;DR angle (decision-first / problem-first / blocker-first)
3. Include dissent? (yes one-line / skip / full context)
4. V1/V2 framing (decision / risk / blocker - phrase to user's words exactly)
5. Action items - all or trim?
6. Side-topics (analytics, SDK, etc) - inline / separate thread / action item / skip
7. @-mentions (whose handles needed)

Iterate on draft - user typically tightens 2-3 times stripping caveats they consider not load-bearing.

## Related

- [[feedback_single_dash]] - never em-dash
