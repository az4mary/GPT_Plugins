# Story Atlas

Story Atlas is a skills-only plugin for original fiction and evidence-led documentaries. It is an independent project, not a migration of or an official replacement for another GPT.

## What it does

| Skill | Use it to |
| --- | --- |
| [Story Atlas](skills/story-atlas/SKILL.md) | Start or resume work and carry forward project constraints, decisions, and approvals. |
| [Fiction workshop](skills/fiction-workshop/SKILL.md) | Build characters and worlds, draft or revise scenes, and check continuity against a story bible. |
| [Documentary research](skills/documentary-research/SKILL.md) | Review the underlying sources, separate claims from evidence, and build a sourced timeline. |
| [Documentary storyline](skills/documentary-storyline/SKILL.md) | Map evidence to scenes, track archival rights, and prepare a treatment for review before scripting. |

## Install for local testing

1. Clone the repository and open its root folder in ChatGPT desktop in Work or Codex.
2. In **Plugins**, choose **GPT Plugins (local)** and install **Story Atlas**. Restart the app if the marketplace does not appear after opening the project. Account or workspace settings may restrict local plugins.
3. Start a fresh conversation and try one of the prompts below.

The marketplace entry is already [in this repository](../.agents/plugins/marketplace.json). If you copy the package into another workspace, follow the [local plugin installation guide](https://developers.openai.com/plugins/build/plugins#install-a-local-plugin-manually) and keep `plugin.json`, `assets/`, and `skills/` together.

## Try a prompt

- **Fiction:** “Draft a first-person scene about a cartographer who discovers her house is missing from every map. Start a story bible only if I ask.”
- **Documentary research:** “Audit these sources. Separate what you've read from what is merely registered, and flag any claim that can't be verified.”
- **Documentary planning:** “Map these verified claims into chronological scene beats. Track asset rights and stop before writing narration.”

## Tools, data, and verification

The package includes no external server, credentials, private project material, or dedicated storage. Host tools like web search and Canvas depend on where the plugin runs. To resume in a new chat, provide the project checkpoint, source ledger, or story bible.

Run the repository checks, then use the [manual smoke tests](qa/smoke-tests.json) to test behavior in a fresh conversation. See [build verification](qa/BUILD.md) for what was and wasn't tested. The GitHub checkout is not a ChatGPT Plugin Directory listing.
