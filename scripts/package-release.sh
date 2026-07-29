#!/usr/bin/env bash
#
# Package the AWS Architecture Diagram Generation Skill into a distributable .zip artifact.
#
# Usage:
#   ./scripts/package-release.sh [version]
#
# Arguments:
#   version  - Semver version string (default: reads from SKILL.md metadata)
#
# Output:
#   dist/aws-architecture-diagram-generation-v<version>.zip
#
# The archive contains everything needed to install or share the skill:
#   - SKILL.md (skill definition)
#   - references/ (icon lookup tables)
#   - assets/ (template diagrams)
#   - scripts/ (export helpers)
#   - LICENSE (if present)
#   - README.md (if present)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Extract version from SKILL.md frontmatter or use argument
if [[ -n "${1:-}" ]]; then
    VERSION="$1"
else
    VERSION=$(grep -m1 'version:' "$PROJECT_ROOT/SKILL.md" | sed 's/.*"\(.*\)".*/\1/' | tr -d '[:space:]')
    if [[ -z "$VERSION" ]]; then
        echo "ERROR: Could not extract version from SKILL.md. Pass version as argument." >&2
        exit 1
    fi
fi

SKILL_NAME="aws-architecture-diagram-generation"
ARTIFACT_NAME="${SKILL_NAME}-v${VERSION}"
DIST_DIR="$PROJECT_ROOT/dist"
STAGING_DIR="$DIST_DIR/.staging/${ARTIFACT_NAME}"

echo "Packaging: ${ARTIFACT_NAME}"
echo "Source:    ${PROJECT_ROOT}"

# Clean previous build
rm -rf "$DIST_DIR/.staging"
mkdir -p "$STAGING_DIR"

# Copy skill files
cp "$PROJECT_ROOT/SKILL.md" "$STAGING_DIR/"
cp -r "$PROJECT_ROOT/references" "$STAGING_DIR/"
cp -r "$PROJECT_ROOT/assets" "$STAGING_DIR/"
cp -r "$PROJECT_ROOT/scripts" "$STAGING_DIR/"

# Include optional files if they exist
for f in LICENSE LICENSE.md README.md CHANGELOG.md; do
    if [[ -f "$PROJECT_ROOT/$f" ]]; then
        cp "$PROJECT_ROOT/$f" "$STAGING_DIR/"
    fi
done

# Remove this packaging script from the staged copy (avoid recursion confusion)
# Keep it — consumers might want to re-package or inspect build tooling

# Remove any OS junk that slipped in
find "$STAGING_DIR" -name ".DS_Store" -delete 2>/dev/null || true
find "$STAGING_DIR" -name "Thumbs.db" -delete 2>/dev/null || true

# Create the zip
mkdir -p "$DIST_DIR"
(cd "$DIST_DIR/.staging" && zip -r "../${ARTIFACT_NAME}.zip" "${ARTIFACT_NAME}")

# Cleanup staging
rm -rf "$DIST_DIR/.staging"

# Summary
ARTIFACT_PATH="$DIST_DIR/${ARTIFACT_NAME}.zip"
ARTIFACT_SIZE=$(du -h "$ARTIFACT_PATH" | cut -f1)

echo ""
echo "✓ Release artifact created:"
echo "  Path: ${ARTIFACT_PATH}"
echo "  Size: ${ARTIFACT_SIZE}"
echo ""
echo "Share or install with:"
echo "  unzip ${ARTIFACT_NAME}.zip -d ~/.kiro/skills/"
