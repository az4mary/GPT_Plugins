# Build verification

## Automated checks

Run the [repository validator](../../scripts/Test-PluginRepository.ps1) from the repository root. It checks marketplace paths, manifest metadata, PNG dimensions, skill headers, local skill references, CSV headers, and smoke-test definitions. GitHub Actions runs the same script.

## Manual checks

The initial v1.0.0 package passed ZIP integrity checks and installed through an isolated Codex CLI marketplace. All four skills were present in the installed copy. That test did not use a real user profile.

The [smoke tests](smoke-tests.json) are a manual test plan, not recorded model runs. They cover fiction drafting and revision, evidence classification, the documentary script gate, archival verification, and resuming without a checkpoint. Live ChatGPT desktop behavior, optional host tools, and a public-directory scan are not verified here.
