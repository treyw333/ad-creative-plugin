# Ad Creative Plugin for Claude Code

Generate scroll-stopping Facebook and Instagram ad copy and images for any business, product, or offer.

## Skills Included

### `/ad-copy`
Generate complete ad copy sets: multiple hooks x 3 lengths (short/medium/long) using proven direct response frameworks (PAS, AIDA, Star-Story-Solution, Before/After/Bridge, Curiosity Gap). Outputs a ready-to-launch `.txt` file with headlines, body copy, descriptions, destination URL, and a campaign tracker spreadsheet.

### `/ad-image`
Generate production-quality ad images using Google's Gemini AI. Choose from 7 visual styles, get automatic QA checks for text artifacts and quality issues, and receive images saved to a local folder ready for upload to Meta Ads Manager.

---

## Installation

1. Open **Claude Code** (the desktop app)
2. Click **Customize** in the left sidebar
3. Under **Personal plugins**, click the **+** button
4. In the "Upload local plugin" dialog, click **Browse files** and select the `ad-creative-plugin.zip` file
5. Click **Upload**

That's it. You should now see `/ad-copy` and `/ad-image` in your slash commands.

---

## Setup for Image Generation

`/ad-copy` works immediately with no setup. `/ad-image` needs a Gemini API key from Google.

**You don't need to do this in advance.** The first time you run `/ad-image`, Claude will walk you through getting your API key step by step and save it for you. It takes about 60 seconds.

If you want to set it up ahead of time:

1. Go to [Google AI Studio](https://aistudio.google.com/apikey)
2. Sign in with your Google account
3. Click **Create API Key** (select "Create API key in new project" if prompted)
4. Copy the key immediately — it starts with `AIza...` and Google won't show it again after you close the dialog
5. Run `/ad-image` — Claude will ask for the key and save it

Your API key and model preference are saved locally in your project so you're never asked again.

### Free vs Paid — We Recommend Paid

There are two Gemini models you can use:

| | Standard (Free) | Premium (Paid) |
|---|---|---|
| **Model** | Gemini 2.5 Flash | Gemini 3 Pro |
| **Cost** | Free | Typically less than $0.50/image |
| **Text rendering** | Sometimes garbled or misspelled | Noticeably better — cleaner, more accurate |
| **Image quality** | Good enough for testing | Best quality for production ads |
| **Rate limits** | Lower | Higher |

**We recommend using the paid tier.** The difference in text rendering is significant — ad images almost always include text (audience callout + CTA), and the free model garbles it more often, which means more regenerations and more time wasted. At under $0.50 per image, it's a worthwhile investment for production-quality output.

You can set a **monthly budget cap** in Google AI Studio so you never get surprised by a bill.

### How to Set Up a Paid API Key

If you already have a free API key, you can upgrade it to paid — you don't need a new key. The key itself stays the same; you just enable billing on the Google Cloud project behind it.

1. Go to [Google AI Studio](https://aistudio.google.com/)
2. Sign in with the same Google account you used to create your API key
3. Click **Get API Key** in the left sidebar
4. Find your existing API key in the list and click the **Google Cloud project name** linked to it (it'll be something like "Generative Language Client" or a project ID)
5. This opens the **Google Cloud Console** for that project
6. In the Cloud Console, go to **Billing** (search for it in the top search bar if needed)
7. Click **Link a billing account**
   - If you don't have a billing account yet, click **Create billing account** and follow the steps (requires a credit card)
8. Once billing is linked, your API key automatically gets paid-tier rate limits

### How to Set a Monthly Budget Cap

This is important — it ensures you stay in control of spending:

1. In the [Google Cloud Console](https://console.cloud.google.com/), go to **Billing**
2. Click **Budgets & alerts**
3. Click **Create budget**
4. Set your target amount (e.g., $20/month or $50/month — more than enough for most ad creative workflows)
5. Configure alert thresholds (e.g., get emailed at 50%, 90%, 100% of budget)

Google will alert you when you approach your limit. The budget cap itself is an alert system — if you want a hard spending stop, you can also set up **billing account spending limits** in the same section.

### Switching Between Free and Paid

You can switch anytime by telling Claude:
- "Switch to premium" or "Use the paid model"
- "Use the free model"

If the premium model fails (billing issue, rate limit), Claude automatically falls back to the free model.

---

## Usage

### Generate Ad Copy
```
/ad-copy https://your-landing-page.com
```
Provide a landing page URL or paste your offer copy. The skill analyzes it and generates multiple ad variations across different hooks and lengths.

### Generate Ad Images
```
/ad-image
```
Works best after running `/ad-copy` first — it picks up the context automatically. Or provide a URL/description directly.

Choose from 7 visual styles:
1. Bold & Graphic
2. Lifestyle Photo
3. Hand-Drawn/Sketch
4. 3D Illustration
5. Editorial/Retro
6. Minimal & Clean
7. UGC-Style

Plus Let AI Decide, Custom, and Carousel options.

### Change Your Settings

- **Switch image model:** "Switch to premium" or "Use the free model"
- **Update API key:** "Change my Gemini API key"

Settings are stored in `.claude/ad-creative.local.md` in your project directory.

---

## Requirements

- **Claude Code** desktop app (Pro or Team subscription)
- **Gemini API key** — free or paid from Google AI Studio (for `/ad-image` only; `/ad-copy` works without it)

No other software, packages, or configuration needed.

## License

MIT
