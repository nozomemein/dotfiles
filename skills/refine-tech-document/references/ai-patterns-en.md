# English AI Patterns (Syntax, Vocabulary, Role Nouns)

Detailed reference for [SKILL.md](../SKILL.md) §3-8 when editing English technical documents.

Treat these as diagnostic clues, not a mechanical blocklist. Keep domain terminology and deliberate voice; cut or make concrete whatever adds tone without substance.

★ Add new recurring tells here as you encounter them.

---

## 1. AI Syntax & Structural Tells (Fix These Before Word Choice)

| Pattern | Typical Tell | How to Rewrite |
|---|---|---|
| Unprompted non-choices | "We do not adopt X", "This design avoids Y" (when nobody asked about X or Y) | Cut unless the reader would naturally expect X or it was a real rejected candidate |
| Contrastive framing | "It's not just X — it's Y", "This isn't about speed; it's about clarity" | Drop the strawman and state Y directly unless correcting an actual misconception |
| Means + inflated abstract outcome | "By introducing X, we enable/unlock/ensure seamless scalability" | State the concrete mechanism and observable effect ("Adding a cache cuts p95 latency from 400ms to 60ms") |
| Nominalization & weak verbs | "perform validation", "achieve optimization", "facilitate communication", "provide support for" | Use the direct verb ("validate", "speed up", "coordinate", "support") |
| Forced groups of three | "fast, reliable, and scalable"; "clarity, consistency, and maintainability" | Keep only the items backed by evidence; use two if two is accurate |
| Lead-in bold bullet lists | `- **Maintainability**: This approach improves...` everywhere | Convert 2–3 short points to prose, or list items directly without abstract labels |
| Actorless passive & vague attribution | "It is widely recognized that...", "Careful consideration is required" | Name who acts or cut the filler |
| Moralizing / summary closers | "Ultimately, ...", "In conclusion, ...", "By doing so, teams can build better software" | End the paragraph once the fact or decision is stated |
| Synonym cycling | Rotating "the service" → "the engine" → "the solution" → "the platform" for the same thing | Pick one accurate name and stick to it |

---

## 2. Empty Vocabulary & Cliché Phrases

| Category | Typical Tells |
|---|---|
| Filler openers | "In today's fast-paced...", "In modern software engineering...", "It is important to note that...", "Worth noting is..." |
| Inflated verbs | `delve`, `leverage`, `harness`, `streamline`, `empower`, `elevate`, `foster`, `unpack`, `navigate`, `underscore`, `spearhead`, `bolster` |
| Empty adjectives / adverbs | `crucial`, `pivotal`, `vital`, `robust`, `seamless`, `comprehensive`, `holistic`, `nuanced`, `cutting-edge`, `game-changing`, `effortlessly`, `fundamentally` |
| Abstract buzz nouns | `landscape`, `ecosystem`, `paradigm`, `synergy`, `tapestry`, `journey`, `pillar`, `realm`, `trajectory` |
| Signposting clutter | "In this section, we will explore...", "As mentioned earlier...", "Let's take a closer look at..." |
| Unsupported hedging / certainty | Unbacked `might`, `arguably`, `simply`, `obviously`, `needless to say`, `clearly` |
| Unprompted both-sidesism | "While X has its own merits, each approach has trade-offs depending on your use case" |

---

## 3. Vague Role Nouns

`owner`, `operator`, `handler`, `manager`, `ledger`, `lease`, `context`, `state`, `service`, `component`, `entity` are fine when they name an established concept (e.g., Kubernetes Operator, Raft lease). Flag them when the reader cannot infer **of WHAT** or **does WHAT** from the surrounding sentences.

| Tell | Rewrite Direction |
|---|---|
| "The request owner processes the event" | Specify which service or caller owns it |
| "Pass the context to the handler" | State what the context carries (e.g., request ID and auth claims) |
| "Acquire a lease before writing" | Name the resource, TTL, and release condition (e.g., a 30s write lock on the partition) |
| "The manager restarts failed workers" | Use the actual component or process name (e.g., `SupervisorProcess`) |
