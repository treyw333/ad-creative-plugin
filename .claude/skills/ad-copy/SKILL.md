---
name: ad-copy
description: Generate scroll-stopping Facebook and Instagram ad copy for any business, product, or offer. Produces campaign briefs, hook variations, and full ad copy using proven direct response frameworks — saved as ready-to-launch files. Also creates systematic variations of winning ad copy — hook swaps, angle swaps, audience shifts, and length remixes. Use this skill whenever the user mentions Facebook ad copy, Instagram ad copy, Meta ad copy, writing ads, ad angles, ad variations, ad hooks, direct response copy, copy frameworks, iterating on winning copy, refreshing ad copy, testing new angles, or wants to generate persuasive copy for paid social campaigns. Also trigger when the user pastes winning ad copy text or a screenshot of ad copy they want to riff on, mentions ad testing, copy refresh, new angles, copy fatigue, or crafting hooks.
---

# Ad Copy Skill

Generate complete, scroll-stopping Facebook/Instagram ad copy for any business, product, or offer. Creates new copy from scratch (from a URL or pasted offer) or generates systematic variations of winning ad copy. Outputs campaign briefs, user-selected hooks, and full ad copy in multiple lengths — all saved as ready-to-launch files under `campaigns/`.

## Workflow Overview

This workflow has two mandatory checkpoints where you STOP and wait for user input via AskUserQuestion before continuing. Do not skip them or auto-advance past them.

**Creating from scratch:**
1. **Check for existing brief** — Skip the scrape if we've already done this
2. **Capture** — Scrape or receive landing page content
3. **Analyze** — Identify audience, offer, pain points, benefits, CTA, brand colors, page type, business type
4. **Confirm** — Show analysis table → ⛔ STOP: call AskUserQuestion, wait for user approval
5. **Save campaign brief** — Persist everything to disk so it never needs re-scraping
6. **Generate hooks** — Create 8-10 hooks matched to the page/business type → ⛔ STOP: call AskUserQuestion, user multi-selects their favorites
7. **Write copy** — Auto-match each selected hook to the best framework, write 3 lengths per hook
8. **Save output** — Save to `.txt` file, offer image prompts

**Iterating on a winner:**
1. **Receive winning copy** — User pastes text or screenshot of winning ad copy
2. **Analyze the winner** — Break down what's working (hook, framework, angle, tone, audience, CTA)
3. **Choose variation strategy** — Hook swap, angle swap, audience shift, length remix, or framework swap
4. **Generate variations** — Produce new copy that changes one variable while preserving what works
5. **Save output** — Save to dated variations file alongside the original

---

## Step 1: Check for Existing Campaign Brief

Before scraping anything, check if a campaign brief already exists for this domain.

### Determine the campaign folder

Extract the **root domain** from the URL (strip `www.`, subdomains, path, and TLD). Examples:
- `https://www.leadvaultsolutions.com/hvac` → `leadvaultsolutions`
- `https://master.agencycoach.com/offer` → `agencycoach`
- `https://acmeplumbing.com` → `acmeplumbing`

Look for `campaigns/[root-domain]/campaign-brief.md`.

### If a brief exists:

Call `AskUserQuestion` with:
- question: "I found an existing campaign brief for this URL. What would you like to do?"
- header: "Brief found"
- multiSelect: false
- options:
  1. label: "Use it as-is", description: "Skip to hook generation using the existing brief"
  2. label: "Update some fields", description: "I'll show you the brief and you can change what you want"
  3. label: "Start fresh", description: "Re-scrape the page and create a new brief"

If "Use it as-is" → read the brief, skip to Step 6.
If "Update some fields" → read the brief, show in a table (Step 4), let user edit, save updated brief, then proceed to Step 6.
If "Start fresh" → continue to Step 2.

### If no brief exists:

Continue to Step 1.5 (if the user provided winning copy) or Step 2 (if starting from a URL/paste).

---

## Step 1.5: Winning Copy Variation (when iterating on a winner)

This step activates when the user pastes winning ad copy text, shares a screenshot of ad copy, or says something like "iterate on this copy" / "make variations of this ad" / "riff on this winner" / "test new angles for this copy."

Skip this step entirely if the user is creating copy from scratch.

### Receiving the winning copy

**If the user pastes text:**
Capture the full copy as-is.

**If the user pastes a screenshot/image of ad copy:**
Read the image using Gemini (send it through the API with a prompt like "Transcribe all the ad copy text in this image exactly as written, including emojis, line breaks, and formatting. Also note: any visible headline text, the CTA, and the landing page URL if visible."). Use the transcription as the winning copy text.

### Analyze what's working

Break down the winning copy into its components:

```
Here's what I see in your winning ad copy:

| Element | What's Working |
|---------|---------------|
| **Hook** | [the opening line/audience callout — first 1-2 lines] |
| **Hook Category** | [which hook category it matches: pain point, curiosity, authority, etc.] |
| **Framework** | [which copy framework the body follows: PAS, AIDA, Star-Story-Solution, etc.] |
| **Emotional Angle** | [the dominant emotion: fear, aspiration, curiosity, urgency, social proof, etc.] |
| **Audience** | [who it's targeting] |
| **Tone** | [casual/formal, conversational/technical, urgent/relaxed] |
| **CTA** | [the closing action + URL] |
| **Length** | [short/medium/long — approximate word count] |
```

### Present variation options

Use AskUserQuestion with:

- question: "How do you want to iterate on this winner?"
- header: "Variation"
- multiSelect: false
- options:
  1. label: "Hook Swap", description: "Keep the framework and structure, write new opening hooks from different categories"
  2. label: "Angle Swap", description: "Keep the same hook style but change the emotional angle (pain → aspiration, fear → curiosity, etc.)"
  3. label: "Audience Shift", description: "Keep the structure but retarget to a different or more specific audience"
  4. label: "Length Remix", description: "Your winner is one length — generate the other two lengths using the same hook and framework"

### How each variation works

**Hook Swap** — The body framework, emotional angle, tone, and CTA stay the same. You write 3-5 new hooks from different hook categories (read `references/hook-frameworks.md`), then rebuild the body copy to flow naturally from each new hook while keeping the same framework structure. This answers: "Is it the hook or the body that's driving this ad?"

When generating new hooks:
- Pull from hook categories that are different from the original
- Keep the audience callout format the same (if the winner opens with "Hey Phoenix Dentists!" the variations should too)
- Each hook should take a meaningfully different angle of entry — don't just rephrase the same idea
- Write all three lengths (short/medium/long) for each new hook

**Angle Swap** — The hook category, framework structure, audience, and CTA stay the same. You change the emotional register. Examples:
- Pain → Aspiration: "Tired of empty chairs?" → "Imagine a fully booked schedule every week"
- Fear → Curiosity: "You're losing $10K/month to bad marketing" → "The one thing top dentists do differently with their marketing"
- Urgency → Social Proof: "Don't miss this limited offer" → "127 Phoenix dentists already made the switch"
- Direct → Storytelling: Stat-driven hook → Narrative-driven hook

This answers: "Which emotional angle resonates most with this audience?" Write 3-4 variations, each with a distinctly different emotional register. Maintain the same framework for the body but adjust the emotional tone throughout to match the new angle.

**Audience Shift** — The hook structure, framework, emotional angle, and CTA stay the same. You change who it's targeting. Examples:
- Generic → Specific: "Business Owners" → "Phoenix Plumbers"
- One niche → Adjacent niche: copy for dentists → adapted for chiropractors
- Broad → Narrow: "Home services companies" → "HVAC companies doing $500K-$2M/year"
- Geographic shift: "Phoenix" → "Scottsdale" or "Dallas"

This answers: "Does this winning copy transfer to other audiences?" Write 3-4 variations. Each should feel native to the new audience — swap industry-specific pain points, benefits, and proof elements. Don't just find-and-replace the audience name; rewrite the supporting details so they ring true for the new target.

**Length Remix** — The hook, framework, angle, audience, and CTA all stay the same. You produce the lengths that don't exist yet. If the winner is medium-length, generate a short and a long version. This answers: "Does this copy work better shorter or longer?" Maintain the exact same hook and closing CTA. For shorter: ruthlessly cut to the most essential points. For longer: expand with more proof, more story, more specificity — but don't pad with filler.

### After the user picks a strategy

1. If a campaign brief exists for this offer, read it for additional context (pain points, benefits, proof elements) to inform the variations
2. Generate the variations following the rules above and the standard copy rules (anti-AI writing, Meta compliance, audience callout first, CTA + URL last)
3. Save to a run subfolder: `campaigns/[root-domain]/[YYYY-MM-DD]-[variation-strategy]/ad-copy-variations.txt` (e.g., `campaigns/leadvaultsolutions/2026-03-25-hook-swap/ad-copy-variations.txt`) with this header format:

```
===================================
META AD COPY VARIATIONS — [OFFER NAME]
===================================
Generated: [date]
Original Winner: [first ~15 words of winning copy]...
Variation Strategy: [Hook Swap / Angle Swap / Audience Shift / Length Remix]
What Changed: [description of what's different]
What Stayed: [description of what's preserved]
===================================
```

Then use the same per-hook format as the standard ad-copy output (HEADLINE, DESCRIPTION, SHORT, MEDIUM, LONG).

4. Present the file and tell the user:

```
✅ Variations ready!

📁 File: campaigns/[root-domain]/[date]-[strategy]/ad-copy-variations.txt
🏆 Original winner preserved — this file contains only the new variations.

Testing tip: Run 1-2 variations alongside your original winner in separate ads within the same ad set.
If a variation beats the original, you've found your new control. Then iterate on THAT one.
```

---

## Step 2: Capture Landing Page Content

When the user provides a URL:
- Use `curl` via Bash to fetch the page HTML: `curl -sL "[URL]"` — this is the most reliable method and avoids issues with browser extensions and WebFetch returning incomplete content (CSS only, etc.)
- Extract from the HTML: headline, subheadlines, body copy, bullet points, CTA text, offer details, any pricing, testimonials, trust signals, and any case studies or client stories (with names, details, results)
- If the page uses heavy JavaScript rendering and curl returns minimal content, try `curl -sL -H "User-Agent: Mozilla/5.0" "[URL]"` as a fallback
- If neither works, ask the user to paste the key content

When the user pastes copy instead:
- Parse it for the same elements above

Save the extracted content as "source material" for all subsequent steps.

---

## Step 3: Analyze the Source Material

From the captured content, identify and organize:

**Target Audience**: Who is this page speaking to? Look for:
- Direct address language ("restaurant owners," "dentists," "local retailers")
- Pain points that imply a demographic
- Industry-specific language or geographic indicators

**Core Offer**: What exactly is being offered?

**Pain Points**: What problems does the audience face? (Extract 3-5)

**Benefits/Outcomes**: What transformation or result is promised? (Extract 3-5)

**Proof Elements**: Testimonials, stats, case studies, trust badges

**Real Client Stories**: Does the page contain named clients with specific details and results? (Needed for Star-Story-Solution framework — note names, details, and outcomes)

**CTA**: What action should the reader take?

**URL**: The landing page URL

**Brand Colors**: Extract the brand's color palette from the landing page. Look for:
- Primary brand color (logo, header, buttons)
- Secondary/accent color (links, highlights, hover states)
- Background tones (dark vs. light theme)
Capture as hex codes (e.g., `#1A73E8`).

**Landing Page Type**: Classify as one of: lead magnet/free guide, webinar/workshop, service page/consultation, case study/portfolio, tool/software demo, course/program, event/conference, e-commerce product page, booking/scheduling page, free estimate/quote page

**Business Type**: Classify as one of: home services, restaurant/food, medical/dental/wellness, real estate, e-commerce/retail, professional services, fitness/coaching, SaaS/tech, salon/spa/beauty, marketing/creative services

**Tone Assessment**: Is the landing page formal or casual? Technical or conversational? Urgent or relaxed? Aspirational or grounded?

---

## Step 4: Confirmation Table + User Approval

⛔ STOP HERE AND WAIT FOR USER INPUT. Do not proceed to Step 5 or beyond until the user has responded to the AskUserQuestion call below. This is a mandatory checkpoint — the user needs to verify the analysis before any copy gets generated.

### Part A: Display the table

Output a markdown table with exactly this structure (fill in the bracketed values):

```
Here's what I pulled from the landing page:

| Field | Details |
|-------|---------|
| **Target Audience** | [inferred audience] |
| **Offer** | [what's being offered] |
| **Top Pain Points** | [pain 1], [pain 2], [pain 3] |
| **Key Benefits** | [benefit 1], [benefit 2], [benefit 3] |
| **CTA** | [action] → [URL] |
| **Brand Colors** | [primary hex] (primary), [secondary hex] (accent), [any others] |
| **Page Type** | [landing page type] |
| **Business Type** | [business type] |
| **Tone** | [tone assessment] |
| **Real Client Stories** | [Yes — names/details found / No — none on page] |
```

Do NOT use bold labels, bullet points, or plain text for this. It MUST be a markdown table with the pipe `|` characters so it renders as a proper table.

### Part B: Call AskUserQuestion — then STOP

Immediately after displaying the table — in the same response — call the `AskUserQuestion` tool with these exact parameters:

- question: "Does this look right, or do you want to change anything?"
- header: "Confirm"
- multiSelect: false
- options:
  1. label: "Looks good — let's go", description: "Everything above is correct, proceed to generating hooks"
  2. label: "I want to adjust some fields", description: "I'll tell you what to change"
  3. label: "Start over with different source", description: "Scrap this and use different source material"

Do NOT just type "Does this look right?" as plain text. You MUST call the AskUserQuestion tool so the user gets clickable buttons. Then STOP and wait for the user's response. Do not continue to Step 5 until the user clicks a button.

If the user selects "adjust some fields", ask which fields to change, update only those fields, then re-display the table and call AskUserQuestion again.

---

## Step 5: Save Campaign Brief

After the user approves the confirmation table, save a campaign brief to disk. This file persists all scraped content and analysis so the page never needs re-scraping.

### File Location:
```
campaigns/[root-domain]/campaign-brief.md
```

Where `[root-domain]` is the root domain extracted in Step 1 (e.g., `campaigns/leadvaultsolutions/campaign-brief.md`). The campaign folder is always the root domain — all runs for any page on that domain live under the same folder. The ad-image skill uses the same folder.

Create the directory if it doesn't exist.

### File Format:

```markdown
# Campaign Brief: [Offer Name]

**Generated:** [date]
**Landing Page:** [URL]

---

## Target Audience
[Full audience description]

## Core Offer
[What's being offered]

## Pain Points
1. [pain 1]
2. [pain 2]
3. [pain 3]
[etc.]

## Benefits / Outcomes
1. [benefit 1]
2. [benefit 2]
3. [benefit 3]
[etc.]

## Proof Elements
[Testimonials, stats, case studies, trust badges — everything found on the page]

## Real Client Stories
[If any named clients with specific details exist on the page, capture them here with all available details: name, business, location, timeline, results. If none, write "None found on landing page."]

## CTA
[Action] → [URL]

## Brand Colors
- Primary: [hex] ([where it appears])
- Accent: [hex] ([where it appears])
- Background: [light/dark, any hex]
- Additional: [any other brand colors]

## Page Classification
- **Landing Page Type:** [type]
- **Business Type:** [type]
- **Tone:** [tone assessment]

---

## Source Material (Raw)

[Paste ALL extracted text from the landing page here — headlines, body copy, bullets, testimonials, everything. This is the raw material that copy and hooks get generated from.]

---

## Hook History

[This section gets updated each time hooks are generated. Tracks which hooks were presented and which ones the user selected.]

### Run 1 — [date]
**Hooks presented:** [list]
**Hooks selected:** [list]

---

## User Overrides

These fields can be edited manually before re-running the skill:

- **Audience override:** [leave blank to use detected audience]
- **Tone override:** [leave blank to use detected tone]
- **Emphasis override:** [leave blank for default — or specify: focus on price, urgency, social proof, etc.]
- **Exclude frameworks:** [leave blank for all — or list frameworks to skip]
```

Tell the user:
```
Campaign brief saved to: campaigns/[root-domain]/campaign-brief.md

This file has everything I scraped from the page. If you want to change the tone, audience, or emphasis before generating copy, you can edit it directly — no need to re-scrape.
```

---

## Step 6: Generate Hooks + User Selection

⛔ THIS IS THE MOST IMPORTANT CHECKPOINT IN THE ENTIRE SKILL. The user MUST choose which hooks to develop before any ad copy gets written. Do NOT skip this step. Do NOT auto-select hooks. Do NOT proceed to Step 7 until the user has picked their hooks via the AskUserQuestion call below.

The whole point of this step is to give the user control over which angles get developed — it's their campaign, their budget, and they know their audience better than we do.

### Select Hook Categories

Read `references/hook-frameworks.md` for the full hook templates, writing rules, and selection guide.

Using the Hook Selection Guide in `hook-frameworks.md`, pick the 3-4 best-fit hook categories based on the detected **landing page type** and **business type**. Cross-reference both tables to find the categories that appear in both.

### Generate Hooks

Generate 2 hooks per selected category (8-10 total). For each hook:

1. Use the template from the matching category in `hook-frameworks.md`
2. Pull specific details from the campaign brief (audience, pain points, benefits, proof elements)
3. Open with a direct audience callout (see "Critical Rule: Audience Callout First" in `hook-frameworks.md`)
4. Make each hook unique — different angles, different emotional registers

### Present Hooks in a Table

Display the hooks grouped by category:

```
Based on your offer and audience, here are hooks across the strongest categories for this type of campaign:

**Pain Point Hooks:**
| # | Hook |
|---|------|
| 1 | [full hook text] |
| 2 | [full hook text] |

**Curiosity Hooks:**
| # | Hook |
|---|------|
| 3 | [full hook text] |
| 4 | [full hook text] |

**Authority Hooks:**
| # | Hook |
|---|------|
| 5 | [full hook text] |
| 6 | [full hook text] |

[etc. for each category]
```

### Ask the user to pick — then STOP

After displaying the hooks table, end your message with:

```
Tell me which numbers you want developed into full ad copy (I recommend 3-5 for good split testing). Or say "show me different hooks" if none of these land.
```

Do NOT use AskUserQuestion here — there are too many hooks for its 4-option limit. Just ask in plain text and wait for the user to reply with their numbers.

Then STOP and wait. Do not write any ad copy until the user has told you which hooks they want.

If the user asks for different hooks, generate a new batch from unused categories or different templates within the same categories. Present again.

Update the campaign brief's "Hook History" section with which hooks were presented and selected.

---

## Step 7: Write Ad Copy

Read `references/copy-frameworks.md` for the full framework details, hook-to-framework pairing guide, and examples.

### Auto-Match Hooks to Frameworks

For each selected hook, match it to the best copy framework using the Hook-to-Framework Pairing Guide in `copy-frameworks.md`. Use the primary framework by default, secondary if:
- The primary was already used for another hook in this batch (variety for split testing)
- Star-Story-Solution is the primary but the campaign brief shows "No real client stories found"
- The secondary is clearly a better fit for the specific hook variation

### Write Copy

For each selected hook, write the ad copy in three lengths:

- **Short** (2-3 sentences after the hook): Punchy, feed-scroll friendly
- **Medium** (4-6 sentences after the hook): More context, good for warm audiences
- **Long** (8-12 sentences after the hook): Story-driven, high detail, good for cold audiences

### Copy Rules (apply to ALL variations)

**Every variation opens with the selected hook** — the audience callout + hook text the user picked. This is the first thing the reader sees. Do not rewrite or soften the hook.

**Last line MUST include the CTA and URL:**
- ">> [CTA text]: [URL]"

**Meta compliance** — read `references/meta-compliance-copy.md` for full rules:
- No personal attributes phrasing ("Are you struggling financially?" -> "Many business owners face...")
- No income/earnings guarantees
- No sensationalized or clickbait language
- No references to Facebook or Meta by name
- Claims must be supportable

**Formatting:**
- Use line breaks between thoughts (feeds reward white space)
- Emojis sparingly — 1-2 per post max, used as visual anchors not decoration
- No hashtags in Facebook ad copy
- The hook (first 1-2 lines) should stay under ~125 characters to remain above the "See more" fold

**Anti-AI Writing Rules** — read `references/ai-writing-guide.md` before writing copy. This is critical. Copy that sounds AI-generated will underperform. Every variation must pass the "human voice" check.

**Star-Story-Solution guardrail** — if a hook got matched to Star-Story-Solution, verify the campaign brief contains real client details before writing. If not, switch to the secondary framework from the pairing guide. Never fabricate names, businesses, locations, or results.

---

## Step 8: Save Output

After generating all copy, create a **run subfolder** inside the campaign folder and save the copy there:

```
campaigns/[root-domain]/[YYYY-MM-DD]-[run-label]/ad-copy.txt
```

Where `[run-label]` is a short descriptor of what was generated:
- For **new copy from scratch**: use the first 2 hook categories selected, lowercased and hyphenated (e.g., `2026-03-22-pain-curiosity`)
- For **variation rounds**: use the variation strategy (e.g., `2026-03-25-hook-swap`, `2026-04-01-angle-swap`)

This keeps each run's output separate so the user can see the full creative history. The campaign brief stays at the top level (`campaigns/[root-domain]/campaign-brief.md`) while each run gets its own dated folder.

### File Format:

```
===================================
META AD COPY — [OFFER NAME]
===================================
Generated: [date]
Landing Page: [URL]
Target Audience: [audience]
Offer: [offer summary]
Brand Colors: [primary hex] (primary), [secondary hex] (accent), [others if any]
===================================

HOOK 1: "[first ~8 words of hook]..." → [Framework Name] structure
-----------------------------------

HEADLINE: [5-8 word attention-grabbing headline]
DESCRIPTION: [1-sentence link description, 25-30 words]

SHORT (2-3 sentences):
[hook + short body]

MEDIUM (4-6 sentences):
[hook + medium body]

LONG (8-12 sentences):
[hook + long body]

===================================

HOOK 2: "[first ~8 words of hook]..." → [Framework Name] structure
-----------------------------------
[same structure]

[...repeat for all selected hooks...]

===================================
```

After saving, present the file with `present_files` so the user can download it.

---

## Step 9: Offer Image Prompts

After presenting the copy file, use `AskUserQuestion` to give the user clickable buttons (do NOT present these as plain text — use the tool so the user gets real buttons to click):

- question: "Want me to generate images to go with this copy?"
- header: "Images"
- multiSelect: false
- options:
  1. label: "Generate with /ad-image", description: "I'll hand off to the ad-image skill to generate images via Gemini"
  2. label: "Give me Gemini-ready prompts", description: "I'll write prompts you can paste into Google AI Studio or the Gemini app"
  3. label: "Skip images", description: "I already have visuals or I'll handle this separately"

If they choose `/ad-image`, the ad-image skill will pick up the campaign brief from `campaigns/[root-domain]/` and the ad-copy from the current run subfolder. Since this is the same session, ad-image will save images into this run folder's `images/` subdirectory and update the tracker spreadsheet with image filenames.

If they want standalone prompts, read `references/copy-frameworks.md` for image-to-copy pairing guidance, then generate one detailed image prompt per hook. Append the prompts to the output `.txt` file under a section called `IMAGE PROMPTS`.

Format each prompt as:
```
IMAGE PROMPT — Hook 1 ("[short hook label]") → [Framework]:
[Full Gemini-ready prompt. Include: style, mood, subject, composition, lighting, color palette from brand colors. Include an audience callout and CTA as large bold high-contrast text in the image. End with: "NO logos. NO brand names. NO watermarks."]
```

---

## Step 10: Create Campaign Tracker Spreadsheet

After the image prompt step (whether the user chose to generate images, get prompts, or skip), create a `.xlsx` spreadsheet that organizes all the ad copy into a launch-ready tracker.

### File Location:
```
campaigns/[root-domain]/[YYYY-MM-DD]-[run-label]/campaign-tracker.xlsx
```

Save it inside the same run subfolder as the ad-copy output from Step 8.

### Columns:

| Column | What goes here |
|--------|---------------|
| **Campaign Name** | `[campaign-slug]-[YYYY-MM-DD]` (same for all rows in this batch) |
| **Ad Set Name** | Target audience from the campaign brief |
| **Ad Name** | `[Framework] - [Length] - [Style if known]` (e.g., `PAS - Short - UGC`). If no image style is known yet, just use `[Framework] - [Length]` |
| **Headline** | The headline from the ad copy output |
| **Body Copy** | The full ad copy text for this variation (hook + body + CTA) |
| **Description** | The link description from the ad copy output |
| **Image File** | Leave blank — the ad-image skill fills this in later when images are generated |
| **Status** | Default to `Not Launched`. Use a data validation dropdown with options: `Not Launched`, `Active`, `Paused`, `Winner`, `Cut` |

### Row structure:

One row per ad variation. If the user selected 5 hooks and each has 3 lengths, that's 15 rows. Each row is a complete ad ready to be copied into Meta Ads Manager.

### Building the spreadsheet:

Use Python with `openpyxl` to create the `.xlsx` file. Write a script that:

1. Reads the ad-copy output file from the current run subfolder
2. Parses each hook's headline, description, and body copy for each length (short/medium/long)
3. Creates one row per variation
4. Adds the Status column as a data validation dropdown
5. Auto-sizes columns for readability
6. Saves to the run subfolder as `campaign-tracker.xlsx`

After saving, tell the user:

```
📊 Campaign tracker saved to: campaigns/[root-domain]/[run-folder]/campaign-tracker.xlsx

Each row is one ad variation ready for Ads Manager. The Image File column is empty for now — if you run /ad-image next, it'll fill in automatically.
```

---

## Important Reminders

- The user's goal is SPEED — don't over-explain or ask unnecessary questions
- Every hook opens with a direct audience callout — first words, not buried
- Every variation ends with CTA + URL
- Check `references/ai-writing-guide.md` before writing — not after
- Check `references/meta-compliance-copy.md` before finalizing
- Star-Story-Solution is ONLY for real stories with real details — never fabricate
- When in doubt about voice: read the copy out loud. If it sounds like a robot wrote it, rewrite it
- The campaign brief is the persistent artifact — everything flows from it
- On re-runs, always check for an existing brief first
