# RPE Cloud — Phase 1

## What is configured

The repository includes a manually triggered GitHub Actions workflow:

- Workflow: **RPE Cloud - SkillSpector**
- File: `.github/workflows/rpe-cloud-skillspector.yml`
- Scanner: NVIDIA SkillSpector, installed from its published Python package
- Mode: static analysis only (`--no-llm`)
- Target: `.rpe/skills/rpe-video-studio`
- Output: JSON report uploaded as an Actions artifact for 14 days

## How to run it

1. Open the repository on GitHub.
2. Select **Actions**.
3. Open **RPE Cloud - SkillSpector**.
4. Select **Run workflow** and confirm.
5. Open the completed run and download the artifact named `rpe-skillspector-report`.

## Cost and privacy boundaries

- This workflow uses a temporary GitHub-hosted runner; it is not a persistent server.
- It does not request GPU resources.
- It does not configure an LLM provider or require an API key.
- SkillSpector static dependency checks may send dependency names and versions to OSV.dev. No skill file contents are sent for LLM analysis because `--no-llm` is enabled.
- The workflow has read-only repository permissions and does not commit reports back to the repository.
- GitHub Actions usage and limits are controlled by GitHub and may change. This setup does not promise unlimited free execution.

## Current scope

This first workflow validates the cloud execution path and scans the RPE Video Studio skill manifest. It does not install or deploy Agent-Reach, Ponytail, Lemo-Opuscar, or FreeLLMAPI. Those tools have different runtime requirements and must be integrated and tested separately.

## Next integration stages

1. Review the first SkillSpector report and fix any findings.
2. Add a separate isolated validation workflow for Ponytail.
3. Evaluate Lemo-Opuscar as a local rendering pipeline (it is not a hosted GPU renderer).
4. Evaluate Agent-Reach with only the source connectors that do not require paid credentials.
5. Keep FreeLLMAPI local/private unless a persistent, secure host is available; never expose its dashboard or API publicly without authentication and network controls.
