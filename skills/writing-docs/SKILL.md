---
name: writing-docs
description: How to write technical documentation that readers actually absorb — front-load conclusions, title sections with findings, keep paragraphs and sentences short, and explain more than feels necessary. Use when writing or reviewing a README, API reference, guide, tutorial, runbook, changelog, or design doc, or when docs exist but nobody can find anything in them. Triggers on documentation, docs, README, API docs, guide, tutorial, runbook, technical writing, developer docs, doc review, "make this clearer", "nobody reads our docs".
---

# Documentation that transfers information

A doc's only job is to move a fact from your head into the reader's head at the lowest possible cost to them. Readers don't read linearly — they scan, find, and leave. Every rule below follows from that.

Scope: prose that explains — READMEs, references, guides, tutorials, runbooks, design docs. Interface copy (buttons, errors, empty states) is the `better-writing` skill.

## Revise in three passes, in this order

Each pass invalidates edits from the pass below it, so never run them out of order:

1. **Structure** — headings, section order, table of contents. Rewriting structure throws away sentence work, so settle it first.
2. **Skimmability** — topic sentences, bullets, tables, bold.
3. **Sentences** — length, branching, pronouns, terminology consistency.

## 1. Make it skimmable

**Title sections with findings, not labels.** "Results" forces the reader to open the section to learn whether it's relevant. "Streaming cut time to first token by 50%" delivers the payload in the title. Test: read only the titles top to bottom — if that doesn't convey the document's conclusions, the titles are labels and must be rewritten.

**Front-load every document and every section.** The most important information goes in the first paragraph. No setup, no narrative arc before the result. A reader who quits after ten seconds should still leave with the main point.

**Open each paragraph with a standalone topic sentence.** Skimmers land mid-document and read first lines only, so the first sentence must parse with zero prior context. Never open with "This means that…" or anything that only makes sense after the previous paragraph.

**Put the topic word first.** The reader should identify a paragraph's subject from its first two words. "To reduce latency, batch requests" beats "Batching, which works several ways, reduces latency."

**Cap paragraphs at four sentences.** Long paragraphs bury information. Give a critical point its own one-sentence paragraph so it can't be missed.

**Add a table of contents to anything longer than one screen.** It works like a hash map for lookup, and it previews scope so readers can tell in seconds whether they're in the right document.

**Default to bullets and tables.** Three or more parallel items become a bulleted list; a comparison across two or more dimensions becomes a table. Prose makes the reader hold structure in working memory that the layout could hold for them.

**Bold the load-bearing phrase, one per paragraph maximum.** Bolding everything bolds nothing.

## 2. Write cleanly

Bad writing burns the reader's attention on parsing instead of understanding.

**Split any sentence with two independent clauses.** Cut adverbs. Cut every word that the sentence survives without.

**Put the frame before the list.** "To make pancakes, you need flour, eggs, milk, butter, and salt" — not "You need flour, eggs, milk, butter, and salt to make pancakes." Left-branching sentences make the reader hold items in memory before learning what they're for.

**Rewrite any heading with a second valid parse.** "Title sections with sentences" can be read as a statement about title-sections; "Write section titles as sentences" cannot. Noun stacks are the usual culprit. Reread every heading looking for the wrong reading.

**Never start a sentence with a bare "this", "that", or "it".** A demonstrative sends the reader back up the page to find the referent. Name it: "This improves throughput" → "Batching improves throughput."

**Use exactly one term per concept.** If it's "input" in the first paragraph it is never "prompt" in the sixth — a reader who sees two words assumes two things. Same for capitalization and punctuation conventions.

**Never narrate the reader's mental state.** "Now you probably want to call a function" is false for every reader who doesn't, and mildly annoying for the ones who do. Write "To call a function…".

## 3. Be broadly helpful

**Write for the least experienced plausible reader.** The cost is asymmetric: over-explaining costs an expert a few skipped seconds — they're skimming anyway — while under-explaining costs a beginner the entire document. Err heavy.

**Expand every abbreviation at first use, in every document.** "RAG (retrieval-augmented generation)". Three words for the expert, a rescued reader for everyone else.

**Explain the obstacles that feel beneath mentioning.** Installing the package, setting the environment variable, where the API key lives. Assume many readers don't speak English as a first language and don't live in your stack.

**Choose the specific term over the familiar one.** "Max token limit" over "context limit"; "input" over "prompt". Vague terms are guessable but not checkable — the reader can't confirm their case is covered.

**Make every code example self-contained and runnable as pasted.** No extra libraries, no "see the setup page first." Each hop to another page is a place readers quit.

**Model best practice in every example.** Readers paste examples straight into production. Never a hardcoded API key, never a swallowed exception, never a disabled certificate check — not even in a snippet that's "just illustrating the idea."

**Write the common problem before the rare one.** Documentation covering what most readers hit is worth orders of magnitude more than documentation covering the exotic case. Rank the backlog by frequency × pain, not by what's interesting to write.

**Ground the topic before diving in.** One or two sentences placing a specialized subject inside the larger system, so the reader knows where they are.

## Breaking these rules

Documentation is an exercise in empathy, so do what genuinely serves the reader. Break any rule here when following it makes a specific document worse — but name the rule you're breaking and the reason. "It felt right" is not a reason.

## Checklist

- [ ] Reading only the section titles conveys the document's conclusions
- [ ] Each document and section leads with its most important point
- [ ] Every paragraph opens with a standalone topic sentence, topic word first
- [ ] Paragraphs ≤ 4 sentences; critical points stand alone
- [ ] TOC on anything over one screen; 3+ items bulleted; comparisons tabled
- [ ] No heading has a second parse; no sentence starts with a bare "this"
- [ ] One term per concept, consistent capitalization throughout
- [ ] Every abbreviation expanded at first use
- [ ] Code examples run as pasted, with no secrets or bad habits in them
- [ ] The most frequent reader problem is covered, and covered first
