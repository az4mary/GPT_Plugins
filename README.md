# GPT Plugins

A collection of skills-only plugins for ChatGPT and Codex.

| Plugin | What it does | Version |
| --- | --- | --- |
| [Story Atlas](Story_Atlas_v1.0/) | Develop original fiction or turn verified documentary sources into a timeline and scene map. | 1.0.0 |

## Try Story Atlas

Clone this repository, open it as a project in ChatGPT desktop (Work or Codex), and open **Plugins**. Select **GPT Plugins (local)** and install **Story Atlas**. See the [plugin guide](Story_Atlas_v1.0/README.md) for troubleshooting, example prompts, and what the package does not provide.

The [repository marketplace](.agents/plugins/marketplace.json) points to the checked-in package. No server, API key, or separate ZIP is needed for local testing. This GitHub repository is not a listing in the public ChatGPT Plugin Directory.

## Validate changes

From the repository root, run:

```powershell
powershell -NoProfile -File .\scripts\Test-PluginRepository.ps1
```

PowerShell 7 users can use `pwsh -NoProfile -File ./scripts/Test-PluginRepository.ps1`. [GitHub Actions](https://github.com/az4mary/GPT_Plugins/actions/workflows/validate.yml) runs the same checks on pushes and pull requests. These checks validate the package structure, not the behavior of a live model.

For changes to skill behavior, also try the [manual smoke tests](Story_Atlas_v1.0/qa/smoke-tests.json) in a fresh ChatGPT or Codex conversation. Keep credentials, private source material, and generated exports out of commits.
