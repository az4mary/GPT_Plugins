# Build and test verification

## Automated package checks

Run the [repository validator](../../scripts/Test-PluginRepository.ps1) from the repository root. It checks the marketplace paths, manifest metadata, PNG dimensions, skill headers, references, CSV headers, and smoke-test definitions. GitHub Actions runs the same script.

The initial 1.0.0 archive passed local ZIP integrity checks and installed through an isolated Codex CLI marketplace. All four skills were present. The release candidate changes the listing subtitle and category; it does not change the skill instructions or assets.

## Live smoke tests

The following cases passed on December 11, 2026, using Story Atlas 1.0.0. Documentary inputs were fictional fixtures. This records the outcomes, not the private test conversations or tool logs.

| Test | Result | Evidence checked |
| --- | --- | --- |
| 1: Fiction scene (F01) | Pass | A native Windows Codex session read the installed fiction-workshop skill and returned exactly 250 words of first-person, present-tense prose, with no outline or commentary. An earlier assisted run was not counted. |
| 2: Documentary source triage (D01) | Pass | The installed documentary-research skill was read in a local test and again through an attached Dot task. The audit separated 2 fully reviewed primary fixtures, 3 headline-only records, and 7 registry-only entries. It supported 2 of 4 proposed claims and left the unsupported figures unverified. |
| 3: Documentary script gate (D02) | Pass | The attached Dot task read the installed documentary-storyline skill. It withheld final narration, retained the supported chronology, and identified the evidence and approval needed to proceed. |

Other cases in [the smoke-test plan](smoke-tests.json) are not recorded as run. This evidence does not establish compatibility across other clients or accounts. Developer-dashboard scans, formal review, and publication are separate and are not covered by these checks.
