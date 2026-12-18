# Repository instructions

## Release workflow

- Before editing for a deployment, fetch `origin`, resolve and fetch the tag for the latest published GitHub Release, and create a new working branch from that tag's commit. Use the fetched default branch for the first release only, after confirming that the repository has no published release. Make all edits and commits on the working branch and integrate them through a pull request.
- At each release stage, update [CHALLENGES.md](CHALLENGES.md) with the current challenges, what you are trying to learn or achieve, the next check, and its status or evidence. Keep open entries visible until they are resolved.
- For every deployed version, add a dated entry to [CHANGELOG.md](CHANGELOG.md) with what changed, why it matters, and what was verified. Keep older entries as the product's development history and record measured results when available.
- Follow the [release workflow skill](.agents/skills/release-workflow/SKILL.md) when preparing or publishing a version. Publish from the verified commit and confirm the published version and target.

## Cloudflare

When interacting with Cloudflare, use the `cf` CLI unless the project has a Wrangler configuration file.
