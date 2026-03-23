---
name: ad-image
description: Generate scroll-stopping Facebook and Instagram ad images using Gemini AI for any business, product, or offer. Takes ad copy, a landing page URL, or a winning ad screenshot as input, generates multiple images in the chosen visual style, QA-checks for text readability and quality issues, and saves everything organized under a campaigns folder. Also creates systematic variations of winning ads — style swaps, hook swaps, specificity shifts, and fatigue refreshes. Use this skill whenever the user mentions creating ad images, ad creatives, generating images for Facebook ads, Instagram ad visuals, ad image styles, Gemini image generation for ads, iterating on winning ads, creating ad variations, refreshing ad creative, beating creative fatigue, or wants to produce visual assets for paid social campaigns. Also trigger when the user pastes a screenshot of an ad they want to riff on, mentions needing fresh creative images, visual ad variations, or when they've already generated ad copy and want matching visuals.
---

# Ad Image Skill

Generate production-quality Facebook/Instagram ad images using Gemini AI for any business, product, or offer. Creates new images from scratch (using ad-copy output, a URL, or a description) or generates systematic variations of winning ads. QA-checks everything and saves it organized under a `campaigns/` folder.

---

## Step 0: Check Settings (do this FIRST, every time)

Check if the file `.claude/ad-creative.local.md` exists in the current project directory.

### If the file exists:
Read it and extract:
- `gemini_api_key` — the user's API key
- `gemini_model` — their preferred model

### If the file does NOT exist:
Walk the user through setup. This only happens once.

**First, ask for their API key:**

```
To generate ad images, I need a Gemini API key (free).

Here's how to get one in about 60 seconds:
1. Go to https://aistudio.google.com/
2. Sign in with your Google account
3. Click "Get API Key" in the left sidebar
4. Click "Create API Key"
5. Copy the key that appears (starts with AIza...)

Paste your API key here and I'll save it so you never have to do this again.
```

Wait for them to paste the key.

**Then ask which model they want:**

```
Which image quality do you want as your default?

1. Standard (Free) — No cost, good quality, up to ~500 images/day
2. Premium (Paid) — Highest quality, requires billing enabled on your Google AI Studio account

You can change this anytime.
```

**Save both to `.claude/ad-creative.local.md`:**

```markdown
---
gemini_api_key: [THEIR_KEY]
gemini_model: gemini-2.5-flash-image
---
```

Or if they chose Premium:

```markdown
---
gemini_api_key: [THEIR_KEY]
gemini_model: gemini-3-pro-image-preview
---
```

If the user ever says "switch to premium", "use the free model", "change my API key", etc., update the file accordingly.

---

## Workflow Overview

1. **Check Settings** — Load or set up API key + model preference (Step 0 above)
2. **Get Context** — Pull from winning ad, campaign brief, ad-copy output, or ask for URL/copy
3. **Confirm Offer + Audience** — Quick check before generating
4. **Choose Variation Strategy** (if iterating on a winner) — Pick what to change and what to keep
5. **Choose Style** — User picks from 7 visual presets (or Custom/Random/Carousel). Skipped if variation strategy already determines style.
6. **Set Count** — Ask how many images
7. **Generate** — Create images via Gemini API, save to run subfolder under `campaigns/[domain]/`
8. **QA Check** — Review for spelling errors, quality issues, compliance
9. **Fix or Approve** — Regenerate if fixes needed, otherwise done
10. **Update Tracker** — If ad-copy ran in the same session, update the tracker spreadsheet with image filenames

---

## Step 1: Get Context

Check for context sources in this priority order:

### Priority 0: Winning ad reference
If the user pastes a screenshot of an ad, shares an image file, or says something like "iterate on this winner" / "make variations of this ad" / "riff on this creative":

1. **Read the image** directly (Claude can read image files natively — just use the Read tool on the image file). Analyze it for: visual style, colors, composition, any text visible, the mood/emotion, what product or service it appears to advertise, and the target audience it seems aimed at.
2. **Extract the key elements** into a structured breakdown:
   - **Visual style**: Which preset does it most closely match? (Bold & Graphic, Lifestyle, etc.)
   - **Color palette**: Dominant and accent colors
   - **Composition**: Layout, focal point placement, how text is positioned
   - **Text on image**: Any headlines, callouts, or CTAs visible — capture the exact wording
   - **Subject/scene**: What's depicted (person, object, abstract, screenshot, etc.)
   - **Mood/emotion**: What feeling does it convey
   - **Audience signal**: Who does this appear to target
3. **Save the reference image** to `campaigns/[root-domain]/reference/winner-[N].png`
4. **Set the `variation_mode` flag** — this tells the workflow to present the Variation Strategy step (Step 2.5) instead of the normal style selection.

If the user also provides ad copy text (either pasted alongside the image or in a separate message), capture that too — it helps inform hook swaps and specificity shifts.

Still check for campaign brief and ad-copy files as additional context, but the winning ad image is the primary input.

### Priority 1: Same-session ad-copy run
If ad-copy just ran in this same session, the run subfolder already exists (e.g., `campaigns/[root-domain]/2026-03-22-pain-curiosity/`). Use that folder — read the campaign brief from the campaign root and the ad-copy output from the run subfolder. Images will go into this same run folder's `images/` subdirectory.

### Priority 2: Campaign brief (different session)
Look for `campaigns/*/campaign-brief.md` in the user's working directory. Match on **root domain** — extract the root domain from the URL (strip `www.`, subdomains, path, and TLD) and look for `campaigns/[root-domain]/campaign-brief.md`. If found, read it — this is the richest source. It contains: target audience, offer, pain points, benefits, brand colors, tone, page/business type, and all scraped content.

### Priority 3: Ad copy output file (different session)
Check for ad-copy output files inside `campaigns/[root-domain]/*/ad-copy*.txt`. If found (but no campaign brief), read the most recent one to extract: target audience, offer, URL, copy hooks, and image prompts (if included).

### Priority 4: Starting fresh
If none of the above exist, ask the user for ONE of the following:
- A landing page URL (fetch with `curl -sL "[URL]"` via Bash to get the page content)
- A paste of their ad copy or offer description

Minimum needed to generate images:
- Who the audience is
- What the offer/service is
- What emotion or outcome the image should convey

### Brand Colors
If a campaign brief exists, it will have brand colors in hex format. Use these to influence the color palette in generated images — incorporate brand colors into backgrounds, accents, or color grading to create on-brand visuals. If the user's brand colors clash with the chosen style preset, favor readability and visual impact but keep at least one brand color present.

---

## Step 2: Confirm Offer + Audience

This step has two parts that MUST both happen, in order. Do not combine them into one message. Do not skip the AskUserQuestion call.

### Part A: Display the table

Output a markdown table with exactly this structure (fill in the bracketed values). If brand colors were found in the ad-copy output file or can be pulled from the landing page, include them.

```
Here's what I'm working with:

| Field | Details |
|-------|---------|
| **Audience** | [target audience] |
| **Offer** | [service/product] |
| **Mood/Emotion** | [what the image should convey] |
| **Brand Colors** | [hex codes if available, or "None detected"] |
```

Do NOT use bold labels, bullet points, or plain text for this. It MUST be a markdown table with the pipe `|` characters so it renders as a proper table.

### Part B: Call AskUserQuestion

Immediately after displaying the table — in the same response — call the `AskUserQuestion` tool with these exact parameters:

- question: "Does this look right?"
- header: "Confirm"
- multiSelect: false
- options:
  1. label: "Looks good — let's pick a style", description: "Everything above is correct, proceed to choosing a visual style"
  2. label: "I want to adjust some fields", description: "I'll tell you what to change"
  3. label: "Start over with different source", description: "Scrap this and use different source material"

Do NOT just type "Does this look right?" as plain text. You MUST call the AskUserQuestion tool so the user gets clickable buttons.

If the user selects "adjust some fields", ask which fields to change, update only those fields, then re-display the table and call AskUserQuestion again.

If brand colors are available, incorporate them into image prompts as part of the color palette guidance (e.g., "Use a color palette anchored by [primary hex] with accents of [secondary hex]"). This keeps generated images on-brand without being rigid about it.

---

## Step 2.5: Variation Strategy (only when iterating on a winning ad)

Skip this step entirely if the user is creating images from scratch (no winning ad reference). Only present this when `variation_mode` is active — meaning the user provided a winning ad screenshot in Step 1.

### Why this matters

The whole point of iterating on a winner is to figure out *what's actually working* in that ad. If you change everything at once, you learn nothing. The strategy here is to change **one variable at a time** so the user can isolate what drives performance.

### Present the breakdown first

Show the user what you extracted from their winning ad:

```
Here's what I see in your winning ad:

| Element | What's Working |
|---------|---------------|
| **Style** | [matched preset or description] |
| **Colors** | [palette description] |
| **Composition** | [layout description] |
| **Text/Hook** | [any visible text, headline, callout] |
| **Subject** | [what's depicted] |
| **Mood** | [emotion/feeling] |
```

### Then present variation options

Use AskUserQuestion with these options:

- question: "How do you want to iterate on this winner?"
- header: "Variation"
- multiSelect: false
- options:
  1. label: "Style Swap", description: "Keep the same hook and concept, change the visual style (e.g., your lifestyle photo becomes Bold & Graphic or UGC-style)"
  2. label: "Hook Swap", description: "Keep the same visual look, change the headline/callout/CTA text"
  3. label: "Specificity Shift", description: "Keep everything but make it more specific (different audience, location, demographic) or more general"
  4. label: "Fatigue Refresh", description: "Keep everything conceptually identical but regenerate with enough visual difference that Meta treats it as new creative"

### How each variation works

**Style Swap** — The concept, audience callout, CTA, and emotional tone stay the same. You change the visual preset. This answers: "Does this message work better as a lifestyle photo or a bold graphic?" After the user picks this, present the full style menu (Step 3) but pre-select the styles that are most different from the original. Generate the same number of images they'd normally request, all in the new style.

**Hook Swap** — The visual style, composition, colors, and mood stay the same. You change the text overlay — the audience callout, CTA, or both. Ask the user: "What new hook or CTA do you want to test?" If they have ad-copy output, suggest hooks from different copy angles in that file. This answers: "Is it the image or the headline that's driving this ad?"

**Specificity Shift** — Everything stays the same structurally, but you adjust the specificity. Examples:
- Generic → Specific: "Business Owners" → "Phoenix Plumbers"
- Broad demographic → Narrow: general person → specific age/gender/setting
- One niche → Adjacent niche: dentist scene → chiropractor scene
This answers: "Does this creative concept transfer to other audiences?"

**Fatigue Refresh** — This is for ads that were performing well but have slowed down from frequency fatigue. Keep the concept, style, colors, text, and mood identical. But regenerate the image so it looks visually distinct — different person, different angle, different background, different lighting. The goal is for Meta's algorithm to recognize it as a "new" creative while the human viewer gets the same message. Generate 3-5 variations so the user can rotate them.

### After the user picks a strategy

Capture what stays the same and what changes. Then:
- If **Style Swap**: proceed to Step 3 (style menu) with context about what to preserve
- If **Hook Swap**: ask for the new hook/CTA text, then skip Step 3 (use the same style as the winner) and proceed to Step 4 (count)
- If **Specificity Shift**: ask what to shift (audience, location, demographic, niche), then skip Step 3 and proceed to Step 4
- If **Fatigue Refresh**: skip Step 3 and Step 4 (default to 5 images), proceed directly to generation with the original style/concept but varied compositions

In all cases, reference the winning ad's elements when crafting prompts. The Gemini prompt should explicitly describe the elements being preserved (e.g., "same warm editorial photography style with shallow depth of field and golden lighting" for a Hook Swap on a Lifestyle winner).

---

## Step 3: Visual Style Selection

Present the style menu as a **numbered table**. Every option gets a number — including Random, Carousel, and Let AI Decide. Tell the user they can select more than one and can also describe their own style.

```
Which visual style(s) do you want? Select one or more by number (e.g., "1, 5, 7"). You can also describe your own style or drop an inspiration image.

| #  | Style              | Description                                              |
|----|--------------------|----------------------------------------------------------|
| 1  | Bold & Graphic     | High contrast, punchy, graphic design (not photography)  |
| 2  | Lifestyle Photo    | Real person, real moment, authentic and relatable         |
| 3  | Hand-Drawn/Sketch  | Approachable, human, whiteboard/notebook feel             |
| 4  | 3D Illustration    | Modern, glossy, tech-forward rendered scenes              |
| 5  | Editorial/Retro    | Vintage era-inspired (40s-90s), nostalgic, distinctive    |
| 6  | Minimal & Clean    | Sophisticated white space, confident restraint            |
| 7  | UGC-Style          | Raw phone photo, looks like organic content not an ad     |
| 8  | Let AI Decide      | Full creative freedom — AI picks the best visual approach |
| 9  | Carousel           | Multi-slide story arc (each slide generated separately)   |
```

Do NOT use `AskUserQuestion` for this step — there are too many options. Present as a table and let the user type their selection.

Read `references/style-presets.md` for each style's energy, visual directions, and prompt pattern.

Each style has multiple **visual directions** — different ways to interpret the same energy. After the user picks a style, check `campaigns/[root-domain]/prompt-history.txt` (if it exists) to see what directions have been used before for this domain, and pick something different. If the user specifies a particular direction (e.g., "I want pop art" or "make it retro 80s"), use that regardless of history.

If **Let AI Decide**: use the Creative preset from style-presets.md — maximum creative freedom.
If **Carousel**: ask which framework to use — read `references/carousel-frameworks.md`.
If the user **describes their own style** (text or inspiration image): build the prompt around their description, following the same text rules as all presets.

Default dimensions: 1080×1080 pixels. Only change if user explicitly requests it.

---

## Step 4: How Many Images?

**This step is mandatory and separate from Step 3.** ALWAYS ask this as its own follow-up question after the user picks their style(s). Do not skip it, do not assume a number, do not combine it with the style selection — even if the user said "all of them" or seemed eager to get going.

Ask:
```
How many total images do you want? (Recommended: 3-5 per style for split testing)
```

The user gives you a **total number** and you distribute across the selected styles:
- If they picked 1 style and said "5": generate 5 in that style (each with a different visual direction)
- If they picked 3 styles and said "6": generate 2 per style
- If they picked 7 styles and said "15": generate 2 per style (14) + 1 extra in any style (AI picks)
- If the total doesn't divide evenly, distribute as evenly as possible and assign remainders to whichever styles the AI thinks fit best for this offer

Default to 3 per style if they say "a few" or don't specify a number.

---

## Step 5: Generate Images

### Folder Setup

All images go under the `campaigns/` directory, organized by root domain with dated run subfolders.

**Determine the campaign folder:** Extract the **root domain** from the URL (strip `www.`, subdomains, path, and TLD). Examples:
- `https://www.leadvaultsolutions.com/hvac` → `leadvaultsolutions`
- `https://master.agencycoach.com/offer` → `agencycoach`

**Same-session run (ad-copy already ran):**
If ad-copy ran earlier in this session and created a run subfolder, put images inside it:
```
campaigns/[root-domain]/[existing-run-folder]/images/
```
For example: `campaigns/leadvaultsolutions/2026-03-22-pain-curiosity/images/`

**Standalone run (ad-image only, or new session):**
Create a new run subfolder named with date + style(s):
```
campaigns/[root-domain]/[YYYY-MM-DD]-[style-label]/images/
```
For example: `campaigns/leadvaultsolutions/2026-03-22-bold-lifestyle/images/`

**Variation rounds** (iterating on a winning ad) use the variation type as the label:
```
campaigns/[root-domain]/[YYYY-MM-DD]-[variation-type]/images/
```
For example: `campaigns/leadvaultsolutions/2026-03-25-fatigue-refresh/images/`

**Winning ad references** save to a shared reference folder at the campaign level:
```
campaigns/[root-domain]/reference/
```

If no campaign directory exists yet, create one.

### Image Prompt Crafting

Read `references/style-presets.md` for the style's energy, visual directions, and prompt pattern.

**Before writing prompts**: Check if `campaigns/[root-domain]/prompt-history.txt` exists. If it does, read it and note which visual directions have been used before. Pick directions that haven't been tried yet to keep the output fresh across runs.

For each image, craft a Gemini prompt that includes:
- The style's prompt pattern from style-presets.md, filled in with:
  - A specific **visual direction** (from the style's direction list, or the user's custom direction)
  - The target audience context (who should be in or implied by the image)
  - The emotional tone matching the copy angle (if known)
  - A unique scene/composition — no two images in the same batch should use the same direction
- Start with the aspect ratio: `"Generate a square 1:1 image."`
- **Smart text overlay**: Include a short audience callout (e.g., "Attention Plumbers!", "Hey Phoenix Dentists!") and/or a CTA (e.g., "Book Now", "Free Quote"). Keep it to 2-5 words per text element. Explicitly tell Gemini to include ONLY these text elements and no others.
- **Always end with**: `"NO logos. NO brand names. NO watermarks."`

### Generating Images via Gemini API

⚠️ **NEVER use raw curl commands with the API key inline.** The API key must not appear in the chat log. Always use the bundled script below.

Use the bundled generation script at `scripts/gemini-image.sh` (relative to this SKILL.md file's directory). The script reads the API key internally from the settings file so it never appears in the Bash command.

For each image, run:

```bash
bash "<path-to-skill>/scripts/gemini-image.sh" \
  ".claude/ad-creative.local.md" \
  "OUTPUT_PATH" \
  "YOUR_PROMPT_HERE"
```

Where `<path-to-skill>` is the absolute path to the directory containing this SKILL.md file. Replace:
- `OUTPUT_PATH` with the file path like `campaigns/[root-domain]/[run-folder]/images/ad-[style]-[N].png`
- `YOUR_PROMPT_HERE` with the crafted prompt

The script handles everything:
- Reads the API key and model from the settings file (key never appears in the command or chat)
- Properly JSON-escapes the prompt (no manual escaping needed)
- Calls the Gemini API and extracts the image from the response
- Automatically retries with the free model if the premium model fails
- Verifies the output file is valid (> 1KB)
- Prints progress to stderr so you see status without exposing the key

**Do NOT construct curl commands manually, do NOT read the API key into a shell variable, do NOT pass the API key as part of any Bash command.** The script is the only way to call the Gemini API.

### After generating:

Verify each image was created successfully (the script does a basic size check, but also verify the file exists).

### Log prompts to history

Append each prompt used to `campaigns/[root-domain]/prompt-history.txt` so future runs can avoid repeating the same visual direction:

```
---
Run: [run-folder-name]
Style: [style name]
Direction: [which visual direction was used]
Prompt: [the full Gemini prompt]
Result: [image filename]
---
```

Then tell the user:

```
✅ [N] images saved to: campaigns/[root-domain]/[run-folder]/images/

Running QA check now...
```

---

## Step 6: QA Check

After generating all images, perform a QA review of each one by reading the image file. Check for:

### Text Quality Check
- **Intended text** (audience callout, CTA): Verify it's spelled correctly, large enough to read at thumbnail size, and renders cleanly without garbled/distorted characters
- **Unintended text**: Random gibberish, phantom words, or garbled pseudo-text that Gemini sometimes hallucinates — flag and regenerate
- If intended text rendered poorly (misspelled, too small, warped): regenerate with a simplified prompt that emphasizes "large bold readable text"

### Quality Issues
- Distorted faces, hands, or bodies (especially in lifestyle photos)
- Unrealistic lighting or perspective
- Blurry or low-detail areas that would look bad at thumbnail size
- Background elements that compete with the focal point

### Meta Compliance
Read `references/meta-compliance-images.md` for full rules:
- No fake buttons, play icons, or interactive elements
- No before/after body imagery
- No shocking or sensational content
- No weapons, adult content, or prohibited categories
- Image clearly relates to the actual offer/service

### QA Output Format

Report results like this:
```
QA Results:
✅ ad-bold-1.png — Clean, no issues
⚠️ ad-bold-2.png — Text artifact visible in lower right corner → regenerating
✅ ad-bold-3.png — Clean, strong focal point

Fixing issues now...
```

---

## Step 7: Fix Issues

For images with problems, regenerate with a modified prompt:
- Simplify the prompt
- Be more explicit about exclusions
- Adjust composition to remove complex elements that caused artifacts

Re-run QA on regenerated images. Repeat until clean.

---

## Step 8: Final Output

Once all images pass QA:

**For new images (from scratch):**
```
✅ All images ready!

📁 Folder: campaigns/[root-domain]/[run-folder]/images/
📸 Images:
  - ad-[style]-1.png
  - ad-[style]-2.png
  - ad-[style]-3.png
  [etc.]

Ready to upload to Meta Ads Manager.
```

**For variation rounds (iterating on a winner):**
```
✅ Variations ready!

📁 Folder: campaigns/[root-domain]/[run-folder]/images/
🏆 Original winner: campaigns/[root-domain]/reference/winner-1.png
📸 Variations:
  - ad-[style]-1.png ([variation type] — what changed)
  - ad-[style]-2.png ([variation type] — what changed)
  - ad-[style]-3.png ([variation type] — what changed)
  [etc.]

Testing tip: Run these variations alongside your original winner in the same ad set.
Keep the winner running as the control — if a variation beats it, you've found your new winner.
Then iterate on THAT one.
```

---

## Step 9: Update Campaign Tracker Spreadsheet (same-session only)

This step only applies when ad-copy ran earlier in the same session and created a tracker spreadsheet in the current run subfolder. If ad-image is running standalone (no ad-copy in this session), skip this step entirely — no tracker is needed.

### Check for the tracker:

Look for `campaign-tracker.xlsx` in the current run subfolder (e.g., `campaigns/[root-domain]/2026-03-22-pain-curiosity/campaign-tracker.xlsx`).

### If the spreadsheet exists (same-session run):

1. Read the spreadsheet with `openpyxl`
2. List the generated image filenames (e.g., `ad-ugc-1.png`, `ad-bold-2.png`)
3. Match images to copy rows based on which image best fits each variation's angle and emotion:
   - A UGC-style image pairs best with casual, conversational hooks (pain point, curiosity)
   - A Bold & Graphic image pairs best with direct, punchy hooks (authority, contrarian)
   - A Lifestyle image pairs best with aspirational or story-driven hooks
   - When there are fewer images than rows (which is normal), reuse images across multiple rows — the same image can work with different copy lengths of the same hook
4. Fill in the "Image File" column with the relative path from the run folder (e.g., `images/ad-ugc-1.png`)
5. If image style is now known, update the "Ad Name" column to include it (e.g., `PAS - Short` → `PAS - Short - UGC`)
6. Save the updated spreadsheet

Tell the user:
```
📊 Campaign tracker updated with image assignments: campaigns/[root-domain]/[run-folder]/campaign-tracker.xlsx

Each ad variation now has a matched image. Review the pairings and swap any that don't feel right before uploading to Ads Manager.
```

### If no spreadsheet exists:

Skip this step — the user ran ad-image standalone. Just present the images as usual.

---

## Carousel Ads

If the user requested a carousel, create a `carousel/` subfolder inside the run's `images/` directory:

```
campaigns/[root-domain]/[run-folder]/images/carousel/
```

Read `references/carousel-frameworks.md` for the full narrative arc frameworks and generation approach.

### Carousel Design Brief (do this BEFORE generating any slides)

Carousels require visual cohesion across all slides. Before generating any images, create a **design brief** that locks down the shared visual DNA:

1. **Pick a color palette**: 2-3 colors max. Define exact colors (e.g., "deep navy #1a2744, coral accent #ff6b5b, white text"). Every slide uses these same colors.
2. **Pick a background pattern**: Decide if slides alternate between light and dark backgrounds using the same palette, or all share one background. Alternating light/dark creates visual rhythm when swiping.
3. **Pick a graphic style**: One consistent visual approach across all slides (e.g., "flat illustration with bold outlines" or "photo with colored overlay" or "geometric shapes"). Every slide should look like it came from the same designer.
4. **Pick a text treatment**: Same font style, size, and placement rules across all slides. Text should appear in the same position on each slide for consistency.
5. **Map the narrative arc**: Which framework? What's the content per slide? (See carousel-frameworks.md)

Write this brief down (you'll reference it in every slide prompt).

### Generating Carousel Slides

⚠️ **Generate slides SEQUENTIALLY, not in parallel.** Each slide prompt must include the full design brief so Gemini maintains visual consistency. After generating each slide, read it back to verify it matches the established look before generating the next one.

For each slide:
1. Start the prompt with: `"Generate a square 1:1 image."`
2. Include the full design brief (palette, background, graphic style, text treatment)
3. Add the slide-specific content (headline, supporting visual)
4. Include: `"This is a standalone ad image. Do NOT include any slide numbers, pagination like '1/5' or '3/7', navigation arrows, swipe indicators, or category labels like 'Pain Point 2' or 'Step 3'."`
5. End with: `"NO logos. NO brand names. NO watermarks."`

Save to: `campaigns/[root-domain]/[run-folder]/images/carousel/slide-[N].png`

---

## Important Reminders

- **Always start prompts with the aspect ratio**: "Generate a square 1:1 image."
- **Always end prompts with**: "NO logos. NO brand names. NO watermarks."
- **Include smart text**: Add an audience callout and/or CTA as large, bold, high-contrast text. Keep each text element to 2-5 words. Do NOT instruct Gemini to avoid all text.
- **Generate different compositions** for each image — variety is what makes split testing valuable
- **QA every image** before calling the job done — garbled text and distorted faces are common. Check that intentional text rendered correctly.
- **If the API key is missing or invalid**: walk the user through setup again (Step 0)
- **Carousel slides**: generate each as a separate call, not a single image
- **ALWAYS use the bundled script** (`scripts/gemini-image.sh`) for ALL Gemini API calls. NEVER use raw curl commands, NEVER read the API key into a variable, NEVER pass the key as part of any Bash command. The script is the only way to call the API — this protects the user's API key from appearing in the chat log.
- **Always ask how many images** (Step 4) as a separate question after style selection — never skip this step
