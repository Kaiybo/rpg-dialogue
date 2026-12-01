# RPG Dialogue: working notes

WoW (Forever, Classic-based client 1.60) addon: CRPG-style NPC conversations. Core in `RPGDialogue/`, content in `RPGDialogue_<Zone>/` packs (Lua data), shared content in `RPGDialogue_World/`.

**Read `HANDOFF.md` (short: user, current state, next step). Don't read the big docs up front.** Open only the section you need:
- `DESIGN.md`: schema (§2 nodes/lines/choices/conditions/effects), UI (§3), integrations (§8). Grep it.
- `CONTENT_GUIDE.md`: before writing dialogue, read §2 (voice) and §7a (depth standard).
- `PACK_AUTHORING.md`: only when adding a zone pack (`tools/new_zone.py`).
- `BRIEF.md`, `LORE_NOTES.md`, `CHANGELOG.md`: reference only; grep, never read whole.

**Looking up an NPC:** `python3 tools/npc.py "Name"` (wiki infobox, location, quotes, quests, any Forever section, and which of our packs already have them). Also `--search "words"`, `--zone "Place"`, `--local "Name"` (offline), `--full`. Source is warcraft.wiki.gg (wowhead is blocked here); quests and IDs on it are original WoW, so still unconfirmed for Forever. Also permitted and allowed in the environment: **wowpedia.fandom.com** and **wowwiki-archive.fandom.com** (MediaWiki APIs at `/api.php`; the archive is vanilla-era wording, good for checking Classic-only lore), **classicdb.ch** (vanilla 1.12 NPC/quest IDs, quest text, spawns) and **wago.tools** (Classic game data tables). Same caveat: none of these confirms Forever.

## Work fast
- The user wants quick, efficient work: make the change and ship. **The user said (0.36.0): "in the future, lets skip all this validation bs."** Don't run the validator, the voice checker, `check_all.py`, the test suite or simulations, and don't have agents run them. The one exception: `luac5.1 -p` on Lua files you changed (seconds), because a syntax error stops the addon loading. Run a real check only when the user asks for one or something is visibly broken.
- Reference only, when the user asks: `lua5.1 tests/run.lua <spec>`, `python3 tools/validate.py --pack RPGDialogue_X`, `python3 tools/voicecheck.py` (~20 min now), `python3 tools/check_all.py --quick`.
- Big content passes: split by pack across parallel agents; give them the voice rules, and tell them not to run checks.

## Release (the user says "put it in the x.y.0 release")
1. `python3 tools/version.py set RPGDialogue x.y.z` (and `set RPGDialogue_<Pack> a.b.c` for each changed pack).
2. Add `## x.y.z (date): Patch Name` to `CHANGELOG.md` (and each changed pack's own `CHANGELOG.md`): user-facing, short. **Every release gets a short, evocative name** (the user asked after 0.92.0), e.g. `## 0.93.0 (2026-11-20): Voices of the Barrens`. The name becomes the GitHub release title.
3. Update `HANDOFF.md` (state + next step only; history lives in the changelog and git).
4. `python3 tools/build_zip.py` (zip in `tools/out/`; send it to the user).
5. Commit, push to the session branch, open a PR (not draft). **Ask the user to confirm before merging a release PR**, then merge it. Once merged to `main`, `.github/workflows/github-release.yml` publishes the GitHub release (tag `v<version>`, zip, changelog notes) automatically, via `tools/gh_releases.py`, which also backfills any version without one.

## Rules that always hold
- Whole-sentence, natural Warcraft voice (no clipped fragments). Player replies 15 words or fewer.
- Alignment only from **stances**: statement replies with `fx.align`, at least two opposing ones per node; questions never shift alignment (engine + validator enforce, 0.33.0).
- Classic-era lore only; nothing later is foreshadowed. IDs not captured yet are `TODO_NPC`/`TODO_QUEST`.
- New files need a full game restart (not /reload); say so in the changelog.
- Don't put the model name in commits or files.
- **No AI attribution in git or on GitHub.** In every clone, before the first commit, run `git config user.name "Volatile"` and `git config user.email "120698359+Kaiybo@users.noreply.github.com"`. No `Co-Authored-By` or `Claude-Session` lines in commit messages, no "Generated with Claude Code" footer or session link in PR descriptions, and no mention of Claude or Anthropic in commit messages, PR titles or release notes. Give every PR a descriptive title and squash-merge it.
- **Merge PRs yourself (user doesn't review them).** Non-release PRs: open (not draft) and merge into `main` right away. Release PRs: ask the user first, since merging publishes the release.
