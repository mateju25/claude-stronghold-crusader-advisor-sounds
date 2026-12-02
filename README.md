# Stronghold Crusader advisor sounds for Claude Code

*"Gold needed, my lord."*

A [Claude Code](https://claude.com/claude-code) plugin. Your advisor from **Stronghold Crusader** speaks up when something happens in a Claude session. Each event gets lines that fit it: a permission request sounds like the treasury running dry, a finished task sounds like a won siege.

## What you'll hear

| Claude event | Advisor says (random pick) |
|---|---|
| Permission requested | "Gold needed." · "Not enough gold, my lord." · "More wood is needed." · "Not enough wood, my lord." · "More stone is needed." · "Recruits needed, Sire." |
| Claude asks a question (`AskUserQuestion`, MCP elicitation) | "A message, Lord." · "A message from your advisor." · "A message from your scribe." |
| Waiting for your input (idle) | "You have been playing a very long time, Sire." · "It's very late, Sire, aren't you tired?" · "What about a snack, my liege?" |
| Task finished | "Victory!" · "We are victorious, Sire!" · "The enemy are vanquished." · "The castle has held firm." |
| Tool failed | "You can't do that, my lord." · "Can't place that there, my lord." · "Work halted, my lord." |
| API error | "You have been defeated." · "We are under attack." |
| Subagent spawned | "A peasant is on his way." |
| Compacting / compacted | "Saving." · "Loading." |
| Session start / resume / end | "Greetings, Sire. The desert awaits you." · "Game running." · "Retire, my lord." |

## Install

Inside Claude Code:

```
/plugin marketplace add <your-github-username>/claude-advisor-sounds
/plugin install stronghold-advisor@claude-advisor-sounds
```

Or from a shell:

```
claude plugin marketplace add <your-github-username>/claude-advisor-sounds
claude plugin install stronghold-advisor@claude-advisor-sounds
```

Restart Claude Code after installing, because plugin hooks only load when a session starts.

### Requirements

You need one of these audio players: `pw-play` (PipeWire), `paplay` (PulseAudio), `afplay` (macOS) or `aplay` (ALSA). The script uses the first one it finds, in that order.

## Settings

Set these as environment variables, or under `env` in `~/.claude/settings.json`:

| Variable | Effect |
|---|---|
| `ADVISOR_SOUNDS=off` | Mute the advisor |
| `ADVISOR_VOLUME=0.5` | Volume from 0.0 to 1.0. Only `pw-play` and `afplay` use it. |

A new line cuts off one that is still playing, so lines never pile up.

## Customising

- `plugin/hooks/hooks.json` decides which category plays on which Claude Code event.
- `sounds.map` decides which game clips belong to each category.
- `transcripts.tsv` lists every advisor line in the game with an automatic transcript, so you can find others you like.

To rebuild the sounds from your own copy of the game, edit `sounds.map` and run:

```
./extract.sh "/path/to/Stronghold Crusader Extreme"
```

This needs `ffmpeg`, because the game stores its speech as IMA ADPCM and the script converts it to plain PCM WAV.

## Layout

```
.claude-plugin/marketplace.json   marketplace manifest
plugin/
  .claude-plugin/plugin.json      plugin manifest
  hooks/hooks.json                event → category wiring
  scripts/play.sh                 plays a random clip from a category
  sounds/<category>/*.wav         the advisor lines
sounds.map                        category → game file mapping
extract.sh                        rebuilds plugin/sounds from a game install
transcripts.tsv                   transcripts of all advisor lines
```

## Disclaimer

Stronghold Crusader and its voice recordings are © Firefly Studios. This is an unofficial fan project, not affiliated with or endorsed by Firefly Studios or Anthropic. If you own the rights and want the audio removed, open an issue and it will be replaced with the extraction-only setup.
