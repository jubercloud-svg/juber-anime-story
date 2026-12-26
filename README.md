# Juber's anime story skill

**Type one line. Get an anime short with a story, characters, voices and sound.**

A free skill for Claude. Tell it something like *"A shy girl in a slow auto gets challenged to a race"*. It asks two quick questions, writes the story, draws the characters and a storyboard for you to approve, makes a cheap 480p test, and then the full film. You never write a prompt.

<p>
<img src="media/auto-race.webp" width="32%" alt="Anime: a small auto rickshaw opens a hidden jet engine">
<img src="media/kite-rooftop.webp" width="32%" alt="Anime: a tiny patched kite unfolds into a giant glowing bunny">
<img src="media/golgappa.webp" width="32%" alt="Anime: a tiny hiccup becomes a giant bird of fire">
</p>

*These films were made with Kling 4.5 on Runway. The previews are small and silent; the real films have voices, music and sound. Their full prompts are in [`references/examples.md`](references/examples.md).*

## What you need
- **Claude Code**, in the Claude desktop app (Code tab) or the terminal
- A **Runway plan that includes Runway MCP** (the connection to Claude). On 25 December 2026, [Runway's pricing page](https://runway.com/pricing) listed it on the Pro and Max plans only. Check the page before you pay for a plan.

The skill is free. The pictures and the videos use your Runway credits. Claude checks the prices with Runway. It tells you what the pictures cost, and waits for your yes before every video. On 26 December 2026, Kling 4.5 cost 6.6 credits a second in 480p and 24.6 in 1080p, so a 30-second story was 198 credits for the test and 738 for the full film, plus about 18 for the three pictures. That is around 950 credits for one 30-second story, so check your plan's monthly credits first.

## Start
**1. Connect Runway.** In Claude, open Customize, then Connectors, then **Add custom connector**. Name it `Runway`, paste `https://mcp.runwayml.com/mcp`, and sign in to Runway. Don't pick "Runway Dev": that one is for developers.

**2. Install the skill.** In the Claude desktop app, open the **Code** tab and paste this. (The normal chat can't install a skill from a link.)
```
Install this skill for me: https://github.com/jubercloud-svg/juber-anime-story
```

**3. Tell it your story.** Start a new session and paste:
```
Use Juber's anime story skill. A shy girl in a slow auto gets challenged to a race.
```

Answer the two questions, look at the characters and the storyboard, and reply the way you would to a person:
```
Make her scarf green. The rest is perfect.
```
```
I approve. Make the video.
```
Claude then tells you the price of the 480p test and waits for your yes.

## More to try
```
Use Juber's anime story skill. A shy tailor's tiny paper boat has to beat a giant speedboat in a flooded street.
```
```
Use Juber's anime story skill. A grandmother and a champion wrestler want the last samosa.
```
```
Use Juber's anime story skill. A 10-second fight between two unarmed fighters on a frozen waterfall, in 9:16.
```

## Good to know
- One film can be 3 to 45 seconds long. For a longer story, make episodes with the same characters.
- The 1080p film is a new take of the same prompt. It won't match the 480p test exactly.
- AI video is not perfect. Claude checks the result and tells you what came out weak.
- Make your own characters. The skill won't copy existing anime characters, series or studios.

## If you're Claude: how to install this skill
When someone asks you to install this skill from this link:

0. If you can't run commands on their computer, you are probably in the normal Claude chat. Tell them to open the Code tab in the Claude desktop app and paste the same line there.
1. Put it in their skills folder. The folder name must be exactly `juber-anime-story`.
   - macOS/Linux: `git clone --depth 1 https://github.com/jubercloud-svg/juber-anime-story.git ~/.claude/skills/juber-anime-story`
   - Windows (PowerShell): `git clone --depth 1 https://github.com/jubercloud-svg/juber-anime-story.git "$env:USERPROFILE\.claude\skills\juber-anime-story"`
   - No git? Download https://github.com/jubercloud-svg/juber-anime-story/archive/refs/heads/main.zip, unzip it, and rename `juber-anime-story-main` to `juber-anime-story` in the same skills folder.
   - Already there? Update it with `git -C ~/.claude/skills/juber-anime-story pull`
2. Check that `SKILL.md` is directly inside that folder.
3. Check that the Runway tools are available. If not, tell them to add the Runway connector.
4. Say it's installed, and that a new session will list it. If they want a film right now, read `SKILL.md` and follow it.

## What's inside
| | |
|---|---|
| `SKILL.md` | the steps Claude follows |
| `references/` | story shape, picture and video prompt parts, checks, five finished films with their full prompts |
| `scripts/frame_sheet.sh` | turns a video into one sheet of frames, so Claude can check it |

By [@ju8er_khan](https://www.instagram.com/ju8er_khan/). Kling 4.5 is made by Kling and Nano Banana 3 by Google; both run on Runway.
