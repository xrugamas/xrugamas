#!/usr/bin/env bash
# Update the star/fork counts on the profile cards from live GitHub data.
# Usage: ./refresh-cards.sh   (needs the GitHub CLI, logged in)
set -euo pipefail
cd "$(dirname "$0")"
for svg in cards/*.svg; do
  repo=$(grep -o 'href="https://github.com/[^"]*"' README.md | sed 's|href="https://github.com/||;s|"||' | grep "/$(basename "$svg" .svg)$")
  read -r stars forks < <(gh repo view "$repo" --json stargazerCount,forkCount --jq '"\(.stargazerCount) \(.forkCount)"')
  sed -i -E "s/★ [0-9]+   ⑂ [0-9]+/★ $stars   ⑂ $forks/" "$svg"
  echo "$repo: $stars stars, $forks forks"
done
