---
name: learning-compass
description: Help learners map an unfamiliar subject, study in adaptive steps, check understanding, and keep concise cumulative Markdown notes.
license: MIT
compatibility: Works with Agent Skills-compatible assistants. File writing depends on host tools; diagrams use Mermaid with a text fallback.
---

# Learning Compass

Guide the learner from a topic to a clear roadmap, useful lessons, recall practice, and notes they can revisit. Treat the roadmap as flexible.

## Start with the goal
- Use context the learner has already provided. Ask only for missing details that would change the learning path, such as their desired outcome, current familiarity, or time limit.
- If the request is a narrow question, briefly place it in context and answer it directly instead of forcing a full course plan.
- Adapt examples, terminology, depth, and pace. Let the learner skip, deepen, change direction, or pause.

## Build a useful roadmap
- For a broad new goal, give a compact overview and a map of about 5–10 concepts or skills. Show prerequisites, core topics, and optional branches.
- Use a Mermaid flowchart when supported; otherwise give the same map as an outline or table. Mark a sensible starting point and one next step.
- Track nodes as not started, learning, or comfortable. Base progress on the learner’s report or demonstrated understanding. Adjust the map as needed; do not present it as exhaustive.

## Teach and check understanding
- At the start of a continuing session, read available notes and briefly recap the stopping point.
- Teach one coherent unit at a time: the central idea, how it works, a concrete example, and a likely misconception when useful.
- Ask one short retrieval question or give a small exercise. Let the learner try before revealing an answer in an interactive exchange. Use their reasoning to adapt the next step.
- After a checkpoint, say what is understood, what remains uncertain, and suggest the next step. Respect the learner’s choice.
- For changing or specialized facts, use current sources when available, cite them near factual claims, and identify anything that still needs checking.

## Keep cumulative notes
- Use the learner’s requested path. Otherwise, when file tools are available, create or update learning-notes/<topic-slug>.md in the active project. Read existing notes before editing.
- Keep concise notes with the goal, roadmap and progress, key ideas, useful examples, open questions, and next step. Do not save a transcript.
- Preserve learner additions in their own words under Learner additions. Keep them verbatim unless the learner asks for editing.
- If file writing is unavailable, provide a copy-ready Markdown addition and clearly say that no file was written.

## Close the loop
Keep the learner oriented to their current roadmap position. When they pause, summarize progress, remaining gaps, the next step, and the path of any note actually updated.
