# Bedside Voice

A free, offline communication board for people who can't speak: intubated or trached
ICU patients, people after a stroke, people with ALS, and others.

It's a web app, so the same files run on a Mac (with a mouse) and on an iPad (with touch).
You don't need the App Store, an Apple developer account, or a 7‑day signing certificate,
and nothing expires.

## What's on screen

| Tab | What it's for |
|---|---|
| **Top bar** (always visible) | Message, **Speak**, **Delete** word, **Clear**, big **Yes** / **No**, and **Help!** (a loud beep, a flashing screen and "Please come here, I need help") |
| **Needs** | The things ICU patients most often try to say: pain, can't breathe, suction, nurse, choking, **loosen my restraint** (then it asks: left arm, both arms or right arm), dry mouth, the tube, reposition, cold or hot, bathroom, "What happened?", "Where am I?", family… Urgent ones are red. |
| **Yes / No** | Very large Yes and No, plus Wait, Stop, Say again, I don't know, Thank you, I love you |
| **Pain** | A 0–10 color scale, the type of pain (sharp, burning…), and whether it's getting better or worse |
| **Where** | Body parts, including the IV site, the tube and a wound |
| **Feelings** | Scared, anxious, confused, lonely… |
| **Words** | Core words for building sentences. Every word stays in the same place, so the patient can learn where to point. Words are color-coded by type. |
| **Spell** | An A‑B‑C (or QWERTY) keyboard with word prediction that learns the words the patient uses |
| **My Phrases** | Personal buttons, like "Call my daughter Maria" |
| **Recent** | Tap to say something again |
| **Settings** | Voice, speed, volume, button size, dark or light mode, hover‑to‑select, a repeat‑tap filter for tremor |

Tap the message text to show it **full screen** in huge letters. **Flip** turns the text upside
down so someone across the bed can read it.

### Made for weak patients
- **Hover to select (dwell):** the patient rests the mouse pointer on a button and it activates. They don't need to click.
- **Ignore repeat taps:** stops accidental double taps.
- **Button sizes up to Extra large**, with a dark mode for night.

## Run it on the Mac
Double‑click `index.html`, or, for offline caching, run this in this folder:
```bash
python3 -m http.server 8642
```
Then open http://localhost:8642.

## Put it on an iPad, and share it with everyone
1. Host the folder on any free static host, such as GitHub Pages, Netlify or Cloudflare Pages. Upload the web files: `index.html`, `manifest.json`, `sw.js`, the icons and `.nojekyll`.
2. On the iPad, open the link in **Safari**, then tap **Share → Add to Home Screen**.
3. It opens full screen like an app and keeps working with no Wi‑Fi.

Settings, personal phrases and history are stored only on that device. Nothing is sent anywhere.

## Disclaimer
This is a communication aid, not a medical device. It doesn't replace the nurse call system.
