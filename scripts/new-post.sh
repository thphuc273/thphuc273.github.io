#!/usr/bin/env bash
# Create a new post: scripts/new-post.sh "Tiêu đề bài viết" [slug]
set -euo pipefail
cd "$(dirname "$0")/.."

title="${1:?Usage: scripts/new-post.sh \"Post title\" [slug]}"
# Default slug: strip Vietnamese diacritics, lowercase, hyphenate.
slug="${2:-$(printf '%s' "$title" | perl -CSA -MUnicode::Normalize -0777 -ne \
  '$_ = NFD($_); s/\p{Mn}//g; tr/\x{111}\x{110}/dD/; $_ = lc; s/[^a-z0-9]+/-/g; s/^-+|-+$//g; print')}"
[ -n "$slug" ] || { echo "Could not build a slug, pass one explicitly." >&2; exit 1; }

file="_posts/$(date +%Y-%m-%d)-${slug}.md"
[ -e "$file" ] && { echo "Already exists: $file" >&2; exit 1; }

sq="'"; yaml_title="${title//$sq/$sq$sq}"  # YAML single-quoted: escape ' as ''
cat > "$file" <<POST
---
title: '${yaml_title}'
description: ""
tags: []
---

POST
echo "Created $file"
