#!/bin/sh

set -e

VERSION=$1
if ! echo "$VERSION" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$'; then
  echo "Usage: $0 vX.Y.Z (got '$VERSION')" >&2
  exit 1
fi
if git rev-parse --quiet --verify "refs/tags/$VERSION" >/dev/null; then
  echo "Tag '$VERSION' already exists" >&2
  exit 1
fi
VERSION_LATEST="latest (unreleased)"
VERSION_AND_DATE="$VERSION (`date`)"
export VERSION_LATEST VERSION_AND_DATE

echo "===> Setting version '$VERSION' 'index.Rmd'..."
perl -pi -e 's/\Q$ENV{VERSION_LATEST}\E/$ENV{VERSION_AND_DATE}/' index.Rmd
echo "==="
echo

echo "===> Generating the epub..."
./_build_with_docker.sh
echo "==="
echo

echo "===> Copying it to the repo..."
cp -f The-1-hour-Event-Storming-book.epub ./published/The-1-hour-Event-Storming-book.epub
echo "==="
echo

echo "===> Creating a commit..."
git add --force index.Rmd published
git commit --message "New book version: $VERSION"
echo "==="
echo

echo "===> Adding a tag..."
git tag --annotate $VERSION --message "$VERSION"
echo "==="
echo

echo "===> Setting version '$VERSION_LATEST' 'index.Rmd'..."
perl -pi -e 'print "**$ENV{VERSION_LATEST}**\n\n- ...\n\n" if /\Q$ENV{VERSION_AND_DATE}\E/' index.Rmd
git add index.Rmd
git commit --message "Add $VERSION_LATEST section in version information"
echo "==="
echo

echo "===> Pushing..."
git push --follow-tags
echo "==="
echo

echo "===> YOU: Send a kit.com broadcast to all subscribers with the summary of the changes since last version, and link to download the latest version. Duplicate the "[Event Storming Journal] \<VERSION\> \"The 1-hour Event Storming Book\" https://app.kit.com/campaigns/16994614/draft broadcast in kit.com" (Press a key when done)"
read
