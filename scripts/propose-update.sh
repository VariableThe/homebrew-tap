#!/usr/bin/env bash
# Opens, or finds, the pull request for an update already written to $FILE.
set -euo pipefail

branch="bump/$PACKAGE-$VERSION"
export GH_REPO="$GITHUB_REPOSITORY"
gh auth setup-git --hostname github.com

# Forks can use the same branch name, so only consider this repository's PRs.
pr="$(gh pr list --state all --base main --head "$branch" --limit 100 \
  --json number,state,isCrossRepository \
  --jq '[.[] | select(.isCrossRepository | not)] | max_by(.number) // empty | "\(.number) \(.state)"')"
number="${pr%% *}"
state="${pr##* }"
if [[ "$state" == CLOSED || "$state" == MERGED ]]; then
  echo "::notice::Pull request #$number for $PACKAGE $VERSION is already $state. Not reopening it."
  exit 0
fi

if remote="$(git ls-remote --exit-code origin "refs/heads/$branch")"; then
  head="${remote%%[[:space:]]*}"
  git fetch --quiet origin main "$head"
  base="$(git merge-base origin/main "$head")"
  if [[ "$(git diff --name-only "$base" "$head")" != "$FILE" ]] ||
    ! git show "$head:$FILE" | cmp -s - "$FILE"; then
    echo "::error::$branch has other changes. Review and merge it by hand." >&2
    exit 1
  fi
  result="$(gh api "repos/$GITHUB_REPOSITORY/commits/$head/status" \
    --jq '[.statuses[] | select(.context == "Homebrew install")][0].state // ""')"
  if [[ "$result" == failure && "$GITHUB_EVENT_NAME" != workflow_dispatch ]]; then
    echo "::notice::$PACKAGE $VERSION already failed verification. Run this workflow by hand to retry."
    exit 0
  fi
else
  status=$?
  [[ "$status" == 2 ]]
  git switch --quiet --create "$branch"
  git add -- "$FILE"
  git -c user.name='github-actions[bot]' \
    -c user.email='41898282+github-actions[bot]@users.noreply.github.com' \
    commit --quiet --message "Update $PACKAGE to $VERSION"
  git push --quiet origin "HEAD:refs/heads/$branch"
  head="$(git rev-parse HEAD)"
fi

if [[ -z "$number" ]]; then
  body="Updates $PACKAGE to [v$VERSION](https://github.com/$SOURCE_REPO/releases/tag/v$VERSION).

The downloaded archive matches the release's SHA-256: \`$DIGEST\`.

This merges automatically once the macOS install check passes. If it fails, the tap keeps the current version."
  url="$(gh pr create --base main --head "$branch" --title "Update $PACKAGE to $VERSION" --body "$body")"
  number="${url##*/}"
fi

gh pr list --state open --base main --limit 200 --json number,headRefName,isCrossRepository \
  --jq '.[] | select(.isCrossRepository | not) | "\(.number) \(.headRefName)"' |
  while read -r old old_branch; do
    if [[ "$old_branch" =~ ^bump/$PACKAGE-[0-9]+\.[0-9]+\.[0-9]+$ && "$old_branch" != "$branch" ]]; then
      gh pr close "$old" --comment "Replaced by #$number." </dev/null
    fi
  done

printf 'number=%s\nhead=%s\n' "$number" "$head" >> "$GITHUB_OUTPUT"
