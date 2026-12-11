# Story Atlas v1.0.0

An independently written, skills-only plugin for original fiction and evidence-led documentaries. It contains no third-party GPT prompt, proprietary assets, private conversation excerpts, project source files, API keys, or external service integrations. It is not affiliated with any similarly named GPT or plugin.

| Skill | Use it to |
|---|---|
| story-atlas | Start or resume, route work, and carry forward approval status |
| fiction-workshop | Develop and revise fiction and maintain a story bible |
| documentary-research | Review actual sources and build a claim ledger and chronology |
| documentary-storyline | Create source-linked scene maps, rights logs, and approval packets |

## Test privately on ChatGPT desktop or Codex

1. Keep this ZIP for sharing or extract its contents as the plugin folder. The ZIP root is the plugin root: `plugin.json` and `skills/` belong together.
2. Expose the folder through a local marketplace using [OpenAI’s local installation guide](https://developers.openai.com/plugins/build/plugins#install-a-local-plugin-manually). In a repository, put the extracted folder at `plugins/story-atlas/`; add the following entry to the repository-root file `.agents/plugins/marketplace.json` (merge into an existing list, do not replace it):

       {
         "name": "local-writing",
         "interface": {"displayName": "Local Writing"},
         "plugins": [{
           "name": "story-atlas",
           "source": {"source":"local","path":"./plugins/story-atlas"},
           "policy": {"installation":"AVAILABLE","authentication":"ON_INSTALL"},
           "category":"Productivity"
         }]
       }

3. Restart ChatGPT desktop, switch to Work or Codex, open Plugins, select the marketplace and install Story Atlas. Start a fresh chat. Try the sample prompts in `qa/smoke-tests.json`. Marketplace availability varies by account, workspace, and client.

A current-project starter: “Use Story Atlas in research-audit mode. Adopt my existing project decision log as the phase record. Audit the materials I provide, flag any unverified claims, and produce no script.”

## Tools and data
No external server or sign-in is required by this package. Host tools such as search, Canvas, and file execution are not bundled or guaranteed. If a tool is missing, the skills fall back to supplied text/files and report the gap. Pass a project checkpoint, source ledger, or story bible when resuming in a new chat; the plugin does not automatically import previous chats or retain projects.

This package is for private testing. It is not uploaded, published, dashboard-reviewed, or verified in a live ChatGPT desktop conversation. For public distribution, complete the verified developer identity and required listing/review details using [OpenAI’s submission guide](https://developers.openai.com/plugins/deploy/submission).
