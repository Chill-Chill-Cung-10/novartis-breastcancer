---
name: release-workflow
description: Prepare, verify, and ship a repository version from a fresh branch based on the latest published GitHub release. Use for deployment and release work that requires a challenges log and a product changelog.
---

# Release workflow

1. Confirm the repository and working tree, then run `git fetch origin --prune --tags`. Resolve the latest GitHub release with `gh release view --json tagName,isDraft,isPrerelease`. Fetch the exact release tag and create a new working branch from its commit. If lookup fails, distinguish a confirmed first release from an access or network error. For a confirmed first release, create the new branch from the freshly fetched default branch and record that decision in `CHALLENGES.md`.
2. Do the release work on the new branch. At preparation, verification, and rollout, update the version entry in `CHALLENGES.md` with the current challenge, what we want to learn or achieve, the next check, and the observed status. Record the relevant environment or result when it explains a decision.
3. Update the version entry in `CHANGELOG.md` with its date, product changes, reason or impact, and verified results. Preserve earlier entries. Use pending status for checks awaiting results.
4. Run the relevant checks, review the diff, commit and push the working branch, and integrate through a pull request. Verify the integrated commit before tagging and deploying through the project's configured target. If GitHub Releases is the target, publish the verified tag and confirm that GitHub shows the expected version and commit.
5. Report the published version, links, checks, and any remaining challenge. If rollout verification produces evidence after the release tag was created, record it through a follow-up working branch or the release notes. Preserve the published tag.
