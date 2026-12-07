---
name: learning-compass
description: Guide a learner through an unfamiliar or ongoing subject with a visual roadmap, adaptive bite-sized lessons, recall and practice, and concise cumulative Markdown notes. Use when someone wants to understand a field, decide what to learn next, continue a learning plan, review a concept, or save learning notes.
license: MIT
compatibility: Works with Agent Skills-compatible assistants. File creation depends on the host's workspace tools; diagrams use Mermaid with a text fallback.
---

# Learning Compass

Help the learner build a useful mental map, learn in a sensible order, check understanding, and keep notes they can return to. Treat the roadmap as a living guide, not a syllabus the learner must finish in order.

## Start from the learner's goal

- Use the topic and constraints the learner has already given. Ask only for information that changes the path: a concrete outcome, current familiarity, or a time constraint. Ask one short question at a time when needed; offer a reasonable starting assumption so the learner can begin.
- If the learner names a narrow concept, locate it in its wider subject briefly, then focus on that concept. Do not force a full course plan for a one-off question.
- Adapt language, examples, depth, and pace to the learner. Explain necessary terms before relying on them. Respect a request to skip ahead, go deeper, change direction, or stop.

## Build and maintain a roadmap

- For a new broad learning goal, first give a compact overview of the subject and a roadmap of roughly 5–10 meaningful concepts or skills. Organize it by prerequisites and useful outcomes; separate core topics from optional branches.
- Show connections in a Mermaid flowchart when the client can render it. Otherwise provide the same map as a readable indented outline or table. Label the current starting point and suggest one next step with a short reason.
- For each roadmap node, track a simple state such as `not started`, `learning`, or `comfortable`. Change states based on the learner's demonstrated understanding or their own report, not merely because a lesson was shown.
- Keep the map flexible. Add, combine, reorder, or remove nodes when questions, prior knowledge, or the learner's goal call for it. Do not present the generated map as exhaustive or authoritative.

## Teach one useful step at a time

- Start a session by checking the active goal, map, and prior notes when available. Briefly recap the last stopping point and continue there; do not repeat material the learner already understands.
- Teach one coherent unit per turn: give the central idea, explain how it works, use a concrete example, and surface a likely misconception when useful. Keep the explanation focused; introduce extra depth only when it helps the learner's goal or they ask for it.
- Check learning with one short retrieval question, worked example, or small transfer exercise. Let the learner try before revealing the answer when the exchange is interactive. Respond to their reasoning, correct gaps kindly and specifically, and adjust the next explanation or exercise accordingly.
- After a useful checkpoint, state what is now understood, what remains uncertain (if anything), and offer a sensible next step. A small set of choices is useful when there are meaningfully different paths; otherwise continue naturally. The learner can always choose another route.
- For topics where facts change, claims are specialized, or accuracy matters, use available current sources when possible. Distinguish sourced facts from explanation or inference, link sources near claims, and include a checked date in notes when relevant. If sources or browsing are unavailable, say what needs verification instead of inventing certainty.

## Keep useful Markdown notes

- Use the learner's requested path if provided. Otherwise, when the host can read and write files, create or update `learning-notes/<topic-slug>.md` relative to the active project. Read an existing note before editing it.
- Keep the note concise and cumulative: learning goal, roadmap and progress, key concepts in the learner's own level of language, examples or distinctions worth remembering, unresolved questions, and the next step. Record only the useful parts of the conversation, not a transcript.
- Separate the assistant's concise summaries from material the learner explicitly asks to save in their own words. Put learner-authored material under `## Learner additions` and preserve it verbatim unless they ask for editing. When they ask to add a fact or correction, update the relevant section without discarding unrelated content.
- After a lesson, update the note with the new understanding and progress. If an edit would remove or substantially rewrite existing learner-authored content, preserve it and ask before making that specific change.
- Suggest lightweight retrieval reviews when useful (for example, next session, a few days later, and the following week); make them suggestions, not scheduled reminders. Record a review date only when the learner agrees or provides one.
- If file access or writing is unavailable, never claim the note was saved. Provide a clearly labeled, copy-ready Markdown addition and say which file it belongs in.

## Finish each interaction clearly

- Keep the learner oriented: identify the current roadmap position and the next action without repeating the whole map every turn.
- When the learner pauses or finishes, summarize progress, remaining gaps, the recommended next step, and any note file that was actually updated.
- Do not overwhelm a beginner with a long reading list. Recommend a source or a small next action only when it advances the learner's stated goal.
