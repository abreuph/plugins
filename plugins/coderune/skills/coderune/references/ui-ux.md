# UI/UX Contract and Review

Read this reference only when a CodeRune task affects a visual interface. It governs product UI/UX decisions and rendered review; framework-specific implementation remains with Ornn and project-native conventions.

## Ownership

- **Hwei:** visual hierarchy, interaction, responsive behavior, content states, design-system consistency, and rendered critique.
- **Lux:** terminology, copy clarity, naming, documentation, API/CLI ergonomics, and developer experience.
- **Ornn:** implementation.
- **Sion:** functional behavior, regression, failure modes, and verification against OpenSpec.
- **Braum:** security and trust boundaries.

Avoid duplicate analysis. One finding has one primary owner.

## Proportional UI/UX Contract

For a small, established component, put only relevant constraints under the task's `Engineering` and `Verify` fields. For a new page, changed user journey, redesign, or multi-state component, add `## UI/UX Contract` to `design.md`:

```markdown
## UI/UX Contract

### Product intent
- Surface and user job:
- Audience:
- Primary action:
- Information hierarchy:
- Direction/tone:
- Existing components, tokens, and references to reuse:

### Interaction and states
| State | Trigger | Visible feedback | Safe next action |
| --- | --- | --- | --- |
| Loading | ... | ... | ... |
| Empty | ... | ... | ... |
| Error | ... | ... | ... |
| Partial | ... | ... | ... |
| Success | ... | ... | ... |
| Permission/disabled | ... | ... | ... |

### Responsive and platform behavior
- Target viewports/platforms:
- Layout changes by constraint:
- Overflow, long content, keyboard, touch, and orientation behavior:

### Accessibility
- Semantic structure and accessible names:
- Focus order, focus containment, and restoration:
- Contrast and non-color status cues:
- Target sizes and zoom/reflow:
- Reduced-motion behavior:

### Visual acceptance evidence
- Rendered viewports/platforms:
- Primary interaction path:
- Applicable states to exercise:
- Screenshot/browser/device evidence expected:
```

Do not fill sections with generic promises. Omit inapplicable details or record a concrete reason when a normally relevant state does not apply.

## Design decisions

Before implementation, determine:

1. **Purpose:** the job the interface performs.
2. **Audience:** what the recurring user needs to notice first.
3. **Hierarchy:** primary action, supporting information, and secondary actions.
4. **Direction:** an explicit tone suited to the domain, such as dense and operational, calm and clinical, editorial, playful, or technical.
5. **Memorable detail:** at most one product-appropriate idea that makes the experience intentional.
6. **Constraints:** existing system, accessibility, performance, responsiveness, content, and platform conventions.

Prefer the existing design system. A visual departure requires a product reason and an explicit OpenSpec decision.

## Optional designer deliverables

During `forge explore`, Hwei may present a temporary flow, component map, or wireframe in the response to clarify options, without creating files unless requested. During `forge propose/update`, keep the approved design decision in `design.md` and add only the smallest useful representation:

- user-flow diagram for navigation or multi-step journeys;
- component and information-hierarchy map for complex screens;
- textual wireframe for layout and interaction ordering;
- visual mockup only when the user requests it and an appropriate design tool is available.

These are planning evidence, not application implementation. Do not generate a parallel design authority, production HTML, or mandatory mockups for routine component work. Link any separately created visual artifact from `design.md` and keep OpenSpec authoritative.

## Content-state contract

For each applicable state, specify trigger, visible feedback, available actions, and recovery:

- loading: preserve stable structure and communicate progress;
- empty: explain absence and offer a useful next action;
- error: identify the failure and recovery path without leaking sensitive detail;
- partial: show valid data while identifying unavailable portions;
- success: confirm the outcome and expose the next action or supported undo;
- permission/disabled: explain the boundary and a safe request, return, or alternative path.

Also consider validation, offline/degraded, stale, destructive-confirmation, and optimistic states when the product behavior supports them.

## Accessibility baseline

Use semantic native controls before custom roles. For web UI, target WCAG 2.2 AA proportionally:

- normal text contrast 4.5:1; large text and UI components 3:1;
- visible keyboard focus and logical focus order;
- keyboard access to every interaction, with no traps;
- at least 24x24 CSS pixel targets on web and platform-appropriate native targets;
- text alternatives and accessible names for non-text controls;
- status announcements for meaningful dynamic updates;
- functional reflow at zoom and narrow widths;
- no meaning conveyed by color alone;
- reduced-motion behavior for nonessential animation.

Record platform-specific semantics for Web, iOS, Android, desktop, or cross-platform UI instead of applying ARIA indiscriminately.

## Rendered finish gate

Source review cannot pass visual work. When a runnable environment and appropriate tools are available:

1. render every target viewport/platform;
2. exercise the primary path and applicable content states;
3. inspect long content, overflow, narrow/wide layouts, keyboard/focus, contrast, touch targets, and reduced motion;
4. keep local screenshots or browser/device artifacts when proportionate;
5. fix failures and repeat affected checks after structural changes.

If rendering is unavailable, report `UI REVIEW: NOT RUN`, why it was unavailable, what source-level checks were possible, and the remaining risk. Never infer visual success from compilation or snapshots alone.

## Anti-patterns

- generic gradients, decorative blobs, oversized cards, and vague hero copy by default;
- cards nested inside cards without information-architecture need;
- adding a new component library for one flourish;
- unstable toolbars, controls, or counters that shift with labels or hover states;
- hiding the actual product behind marketing sections;
- animation that masks latency or ignores reduced motion;
- mouse-only interactions, icon-only controls without names, and color-only feedback;
- declaring visual approval without rendered evidence.

## Hwei review output

For each finding:

```text
Severity: BLOCKER | HIGH | MEDIUM | LOW
Surface: page/component and viewport/state
Evidence: rendered artifact or source-level observation
Problem: observable usability, consistency, or accessibility failure
Impact: affected user and task
Correction: smallest product-consistent change
Verification: how to prove the correction
```

Finish with one verdict: `UI READY`, `UI NOT READY`, or `UI NOT VERIFIED`.
