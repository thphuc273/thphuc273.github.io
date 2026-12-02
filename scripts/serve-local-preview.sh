#!/usr/bin/env bash
# Preview the site at http://localhost:4000 (needs Docker running). Includes drafts.
set -euo pipefail
cd "$(dirname "$0")/.."
docker run --rm -it -p 4000:4000 -p 35729:35729 \
  -v "$PWD":/srv/site -v jekyll-bundle-cache:/usr/local/bundle -w /srv/site \
  ruby:3.3 bash -c "bundle install --quiet && bundle exec jekyll serve --host 0.0.0.0 --livereload --drafts --force_polling"
