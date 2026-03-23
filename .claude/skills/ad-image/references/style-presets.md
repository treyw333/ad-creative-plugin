# Visual Style Presets for Meta Ad Images

Each style defines an **energy** — a feeling and visual category — not a rigid recipe. Within each style there are multiple **visual directions** that produce genuinely different-looking images while staying true to the style's energy. The skill picks a direction the user hasn't used recently (by checking prompt history) to keep things fresh across runs.

Users can also describe their own direction, upload inspiration images, or mix ideas from multiple styles. The directions listed below are suggestions for when someone picks a style but doesn't have a specific vision — they help when you're drawing a blank.

All images are 1080×1080 pixels unless the user specifies otherwise.

---

## Text on Ad Creatives — General Rules

Every ad image should include short, punchy text that makes the ad work harder in the feed. Gemini can render text directly into images — use it.

**What to include:**
- **Audience callout** (upper area): 2-4 words that make the target audience stop scrolling. "Hey Dentists!", "Attention Roofers!", "Phoenix Business Owners" — specific beats generic.
- **CTA or hook** (lower area): 2-4 words that drive action. "Book a Free Call", "Get Your Quote", "See How It Works", or a short hook from the ad copy.

**How to prompt it:**
- Always instruct Gemini to render text as **large, bold, high-contrast type** against the background
- Keep total text to **10 words max** across the entire image (callout + CTA combined)
- Do NOT include body copy, long sentences, or paragraphs — the post text handles that
- Explicitly tell Gemini to include ONLY the callout and CTA text — nothing else. Gemini will sometimes add extra text elements if given creative freedom on visuals. Lock down what text appears.

**Vary the text treatment across images.** Don't use the same approach every time. Pick a different treatment for each image in a batch:
- White bold text with a colored highlight/background bar behind it (Instagram Stories style)
- White bold all-caps text with a dark semi-transparent band behind it
- Colored bold text directly on the image (no band) — works when the background is simple enough
- Black bold text with a bright accent color highlight behind it
- Text with a subtle drop shadow or outline for contrast against busy backgrounds
- Oversized text that fills a large portion of the frame — the text IS the visual element
- Text integrated into the scene (e.g., appearing on a sign, screen, or surface in the image)

**What NOT to do:**
- Don't ask Gemini for "no text, no words, no letters" — this produces blank images that underperform
- Don't include more than 2 text elements per image (one callout + one CTA is the max)
- Don't use small or thin fonts — if it's not readable at 150×150 thumbnail size, it's useless

---

## Preset 1: 🎨 Bold & Graphic

**Energy**: High contrast, punchy, impossible to scroll past. Graphic design, not photography. The kind of image that punches you in the eye before you can keep scrolling.

**Visual Directions** (pick one per image, vary across a set):
- **Pop art / comic book** — Bold outlines, Ben-Day dots, bright saturated colors, comic panel energy
- **Geometric color blocks** — Large shapes, split backgrounds, bold color blocking, clean and structured
- **Street art / wheat paste poster** — Gritty, textured, urban, torn poster edges, layered look
- **Screen-print / halftone** — Retro print aesthetic, visible dot patterns, limited color palette, poster feel
- **Neon on dark** — Glowing bright elements against deep dark background, high drama
- **Cut paper / collage** — Layered shapes, torn edges, tactile craft aesthetic, dimensional feel
- **Typography-dominant** — The text IS the visual. Massive letterforms, expressive type, minimal imagery

**Prompt pattern:**
```
Generate a square 1:1 image. [VISUAL DIRECTION] style graphic design ad for social media. [CONCEPT/SUBJECT related to the offer]. [2-3 sentences describing the specific visual approach, colors, and mood based on the chosen direction]. The image should feel bold, high-energy, and impossible to scroll past. Include ONLY these text elements: "[AUDIENCE CALLOUT]" as large bold type near the top and "[CTA]" as bold type near the bottom. Do not add any other text, labels, or words beyond the callout and CTA. All text must be large, sharp, and high-contrast against the background. NO logos. NO brand names. NO watermarks.
```

---

## Preset 2: 📸 Lifestyle Photo

**Energy**: Real person, real moment. Aspirational but attainable — "that could be me." Authentic, warm, genuine. The opposite of stock photography.

**Scene Directions** (pick one per image, vary across a set):
- **Checking results on phone** — At their workspace, looking at phone with genuine excitement or satisfaction
- **Morning energy** — Walking into the business, coffee in hand, ready to take on the day
- **Candid with client/colleague** — Mid-conversation, laughing, engaged, collaborative moment
- **Celebrating a win** — Fist pump, high-five, huge smile, just got great news
- **Focused at work** — Deep in the zone, competent and confident, professional but real
- **The "after" moment** — Relaxed, satisfied, the feeling of having solved a problem
- **Environmental portrait** — Standing in their space, proud, the business behind them tells the story

**Prompt pattern:**
```
Generate a square 1:1 image. A lifestyle photograph for a Facebook ad. [PERSON DESCRIPTION — age range, what they look like, what they're wearing, their expression] in [SETTING relevant to target audience]. [1-2 sentences describing the specific moment and emotion — what just happened or what they're doing]. The photo should feel candid and genuine, like a friend posted it, not like a stock photo. Warm, natural lighting. Include ONLY these text elements: "[AUDIENCE CALLOUT]" as large bold text with good contrast near the top and "[CTA]" as bold text near the bottom. Do not add any other text. Text should be easy to read but not overpower the photo. NO logos. NO brand names. NO watermarks.
```

**Diversity**: Vary age, gender, ethnicity, and body type across the image set. The audience should see people who look like them.

---

## Preset 3: ✏️ Hand-Drawn / Sketch

**Energy**: Approachable, human, anti-corporate. Like someone explained the concept on a whiteboard or in a notebook. The "someone made this for me" feeling.

**Visual Directions** (pick one per image, vary across a set):
- **Whiteboard explanation** — Diagrams, arrows, circles, annotations on a white/cream background
- **Notebook sketch** — Loose pen-on-paper drawings, margin doodles, casual and personal
- **Infographic doodle** — Organized visual flow but drawn by hand, icons and simple charts
- **Chalkboard** — White/colored chalk on dark board, teacher-explaining-something energy
- **Marker on paper** — Thick marker strokes, highlight colors, bold and simple
- **Blueprint / technical sketch** — Grid paper, precise but hand-drawn, process-oriented feel

**Prompt pattern:**
```
Generate a square 1:1 image. [VISUAL DIRECTION] illustration for a social media ad. [CONCEPT/SUBJECT drawn as a visual — diagram, scene, or explanation]. [1-2 sentences about the specific drawing style, line quality, and accent colors]. Feels approachable, human, and anti-corporate — like someone sketched this to explain an idea. Include ONLY these text elements: "[AUDIENCE CALLOUT]" in large bold hand-drawn style lettering near the top and "[CTA]" in bold hand-drawn text near the bottom. Do not add any other text. All text must be large and clearly readable. NO logos. NO brand names. NO watermarks.
```

---

## Preset 4: 🔷 3D Illustration

**Energy**: Modern, premium, tech-forward. Clean, dimensional, feels like the future. Think Apple product pages, Pixar lighting, or modern SaaS websites.

**Visual Directions** (pick one per image, vary across a set):
- **Floating objects** — Glossy 3D objects related to the offer floating in space, soft shadows
- **Isometric scene** — Top-down angled view of a miniature scene, clean and structured
- **Abstract shapes** — Spheres, toruses, cylinders as design elements, gradient backgrounds
- **Device showcase** — Phone/laptop/tablet rendered in 3D showing relevant content
- **Character illustration** — Stylized 3D character (not realistic) in a relevant scene
- **Product hero** — Single object dramatically lit, premium product photography but rendered

**Prompt pattern:**
```
Generate a square 1:1 image. [VISUAL DIRECTION] 3D illustration for a social media ad. [SPECIFIC OBJECTS or SCENE related to the offer]. [1-2 sentences about lighting, colors, and mood]. Premium, modern, tech-forward aesthetic — clean surfaces, soft shadows, dimensional depth. Include ONLY these text elements: "[AUDIENCE CALLOUT]" in large clean bold sans-serif type near the top and "[CTA]" in bold type near the bottom. Do not add any other text. Text should be modern, clean, and high-contrast. NO logos. NO brand names. NO watermarks.
```

---

## Preset 5: 📰 Editorial / Retro

**Energy**: Nostalgic, distinctive, pattern-interrupting. Nobody else in the feed looks like this. Ranges across decades — each era has its own visual language.

**Era Directions** (pick one per image):
- **1940s-50s Mid-Century** — Painted illustration, muted palette (cream, olive, dusty red, navy), serif type, vintage magazine ad energy
- **1960s-70s Psychedelic** — Saturated colors (orange, purple, teal), flowing organic shapes, wavy type, concert poster energy
- **1980s Neon & Chrome** — Neon pink/cyan glow on black, grid lines, synthwave sunset gradients, Tron/Miami Vice aesthetic
- **1990s Grunge / Zine** — Raw collage, photocopied texture, ripped paper, ransom-note mixed type, fanzine energy
- **Classic Newspaper** — Black and white with red accent, column layout, newsprint texture, "EXTRA!" headline energy
- **Art Deco** — Gold and black, geometric patterns, elegant symmetry, 1920s luxury
- **Propaganda poster** — Bold flat colors, strong diagonal composition, powerful messaging, vintage rally poster feel

**Prompt pattern:**
```
Generate a square 1:1 image. [ERA/DIRECTION] style advertisement. [CONCEPT/SUBJECT in the visual language of that era]. [2-3 sentences describing era-specific visual elements — colors, textures, typography style, composition]. Authentic to the period, not a modern imitation. Include ONLY these text elements: "[AUDIENCE CALLOUT]" in large bold era-appropriate type near the top and "[CTA]" in bold era-appropriate type near the bottom. Do not add any other text. Text should match the era while remaining clearly readable. NO logos. NO brand names. NO watermarks.
```

---

## Preset 6: 🧩 Minimal & Clean

**Energy**: Sophisticated, confident, breathable. The ad equivalent of a deep breath. Says more by showing less. Premium restraint.

**Visual Directions** (pick one per image, vary across a set):
- **Single icon** — One elegant symbol or icon on a clean background with generous space
- **Typography only** — No imagery at all — the callout and CTA ARE the design, arranged beautifully
- **One object, one color** — A single real-world object, one accent color, everything else neutral
- **Centered frame** — Perfect symmetry, framed element, balanced and calm
- **Gradient drift** — Subtle color gradient background, minimal floating element, soft and modern
- **Line art accent** — Thin single-line illustration alongside clean type, delicate and refined

**Background color variety** — Do NOT default to white every time. Vary the background across images in a set:
- Pure white with a bold accent color
- Soft gray or warm cream
- Deep charcoal or black with light text and accent
- Muted pastel (sage, dusty blue, blush, lavender)
- Bold single color (deep navy, forest green, burnt orange) with contrasting text and element

The accent/foreground element should contrast with the background. Dark backgrounds get light text and elements; light backgrounds get dark text with a color accent.

**Prompt pattern:**
```
Generate a square 1:1 image. Ultra-minimal [VISUAL DIRECTION] design for a social media ad. [SINGLE FOCAL ELEMENT related to the concept]. [BACKGROUND COLOR — vary this: e.g., "deep charcoal background" or "soft sage green background" or "warm cream background"] with [CONTRASTING ACCENT COLOR] as the focal element color. At least 60% of the image should be empty space. Extreme simplicity and sophistication. Include ONLY these text elements: "[AUDIENCE CALLOUT]" in large clean bold sans-serif type and "[CTA]" in slightly smaller bold type. Text color should contrast strongly with the background. Do not add any other text. Everything breathes. Premium and confident. NO logos. NO brand names. NO watermarks.
```

---

## Preset 7: 📱 UGC-Style

**Energy**: Raw, unpolished, shot-on-my-phone authentic. Looks like a real person posted it, not a brand. The ad that doesn't look like an ad. Blends into the feed like organic content — people engage before they realize it's an ad.

**Scene Directions** (pick one per image, vary across a set):
- **Selfie at work** — Person taking a selfie in their workspace, genuine expression, arm extended
- **POV / over-the-shoulder** — Looking at a laptop, phone, or document showing results
- **Screenshot** — Phone screen showing a text conversation, notification, review, or results dashboard
- **The "look at this" shot** — Someone pointing at or holding up something related to the result
- **Mirror selfie** — Bathroom or office mirror, phone visible, casual and real
- **Workspace candid** — Just snapped a photo of their desk, tools, or environment, no person needed
- **Reaction face** — Close-up of genuine surprise, excitement, or disbelief — something great just happened

**Prompt pattern:**
```
Generate a square 1:1 image. A raw, authentic-looking smartphone photo for a social media ad — the kind of image that looks like someone posted it from their phone, not like a brand made it. [SCENE DIRECTION: who, where, what moment, what expression]. The image should feel unpolished and real — natural lighting, imperfect framing, smartphone camera quality. Include ONLY these text elements: "[AUDIENCE CALLOUT]" in bold casual type that looks like it was added in a phone app (think Instagram Stories style — maybe with a colored background bar behind it) and "[CTA]" in similar phone-app-style text. Do not add any other text. The whole thing should look like organic social media content, not an ad. NO logos. NO brand names. NO watermarks.
```

---

## Preset 8: 🎨 Let AI Decide

**Energy**: Maximum creative freedom. No style constraints — just make something that stops the scroll. The prompt focuses on the *outcome* (attention-grabbing, audience-relevant, emotionally resonant) rather than dictating any specific visual approach.

**When to use**: When the user wants variety and surprise, or when they've already used the other styles and want something different.

**Prompt pattern:**
```
Generate a square 1:1 image. A scroll-stopping Facebook ad image. The audience is [TARGET AUDIENCE] and the image should make them stop scrolling and feel [DESIRED EMOTION — excited, curious, understood, motivated]. [1-2 sentences about the offer/concept to give Gemini context]. Be visually creative and surprising — I want something that stands out in a crowded social media feed. Include ONLY these text elements: "[AUDIENCE CALLOUT]" as large bold eye-catching text near the top and "[CTA]" as bold text near the bottom. Do not add any other text, labels, or words beyond the callout and CTA. The image should feel premium but approachable. NO logos. NO brand names. NO watermarks.
```

---

## Custom Style (user describes their own)

When the user describes their own style instead of picking a number:
1. If they describe it in text: build the prompt around their description, following the same text rules as all presets
2. If they upload an inspiration image: read it and extract the visual elements (colors, composition, style, mood), then build the prompt to match
3. Include audience callout and CTA text per the general rules

---

## Prompt History

After generating images, log every prompt used to `campaigns/[root-domain]/prompt-history.txt`. This prevents repetition across runs and helps the user see what visual approaches have been tried.

**Before crafting prompts**: Read the existing prompt history for this domain (if it exists). Pick visual directions that haven't been used recently. If the user has already done pop art Bold & Graphic and geometric Bold & Graphic, try street art or neon-on-dark next.

**Log format:**
```
---
Run: [YYYY-MM-DD]-[run-label]
Style: [style name]
Direction: [which visual direction was used]
Prompt: [the full Gemini prompt]
Result: [filename]
---
```

**When the user asks for a specific direction** (e.g., "I want pop art" or "make it look like a retro poster"), use that direction regardless of history — the history is for when the skill is choosing, not for overriding the user.

---

## Cross-Style Principles (apply to ALL styles)

1. **Mobile-first**: Everything must read clearly at phone-screen size. Test mentally at 150×150 pixels.
2. **Contrast ratio**: Foreground elements must have strong contrast against background. If you squint and can't see the focal point, increase contrast.
3. **Single focal point**: One thing the eye goes to first. Not two things competing.
4. **Text discipline**: ONLY include the audience callout and CTA that were specified. Do NOT let Gemini add extra text elements, labels, slogans, or words. Explicitly instruct: "Do not add any other text."
5. **No stock photo energy**: Even Lifestyle photos should feel candid, not posed. Even Minimal designs should feel intentional, not lazy. The enemy is generic.
6. **Text must be readable**: Any text in the image must be large enough to read at thumbnail size (150×150). If it's not readable at that scale, simplify or enlarge.
7. **Variety within a set**: When generating multiple images in the same style, use different visual directions for each. The whole point of split testing is to find what works — identical-looking images don't test anything.
