#!/bin/bash

# Daily Backup Script for BMAD Installer Multi-Agent Development
# Usage: ./scripts/daily-backup.sh [optional-suffix]

set -e

# Get current date and branch info
DATE=$(date +%Y-%m-%d)
CURRENT_BRANCH=$(git branch --show-current)
CURRENT_COMMIT=$(git rev-parse --short HEAD)
SUFFIX=${1:-""}

# Determine phase from current branch
if [[ $CURRENT_BRANCH == *"phase-1"* ]]; then
    PHASE="phase1"
elif [[ $CURRENT_BRANCH == *"phase-2"* ]]; then
    PHASE="phase2"
elif [[ $CURRENT_BRANCH == *"phase-3"* ]]; then
    PHASE="phase3"
elif [[ $CURRENT_BRANCH == *"feature"* ]]; then
    # Extract feature name for Phase 2 feature branches
    PHASE=$(echo $CURRENT_BRANCH | sed 's/feature\///g' | sed 's/-/_/g')
else
    PHASE="main"
fi

# Create backup branch name
if [[ -n $SUFFIX ]]; then
    BACKUP_BRANCH="backup/${DATE}-${PHASE}-${SUFFIX}-${CURRENT_COMMIT}"
else
    BACKUP_BRANCH="backup/${DATE}-${PHASE}-${CURRENT_COMMIT}"
fi

echo "🔄 Creating daily backup..."
echo "📅 Date: $DATE"
echo "🌿 Current Branch: $CURRENT_BRANCH"
echo "📦 Commit: $CURRENT_COMMIT"
echo "💾 Backup Branch: $BACKUP_BRANCH"

# Ensure we have all changes committed
if [[ -n $(git status --porcelain) ]]; then
    echo "⚠️  You have uncommitted changes. Please commit them first:"
    git status --short
    echo ""
    echo "Quick commit suggestion:"
    echo "git add -A && git commit -m \"checkpoint: end of day backup\""
    exit 1
fi

# Create and push backup branch
echo "🚀 Creating backup branch..."
git checkout -b "$BACKUP_BRANCH"

echo "☁️  Pushing to remote..."
git push origin "$BACKUP_BRANCH"

echo "↩️  Returning to original branch..."
git checkout "$CURRENT_BRANCH"

echo "✅ Daily backup completed successfully!"
echo "💾 Backup branch: $BACKUP_BRANCH"
echo "📍 You can recover with: git checkout $BACKUP_BRANCH"

# Optional: Create a recovery instruction file
cat > ".ai/last-backup-info.txt" << EOF
Last Backup: $(date)
Branch: $BACKUP_BRANCH
Original Branch: $CURRENT_BRANCH
Commit: $CURRENT_COMMIT

To recover:
git checkout $BACKUP_BRANCH
git checkout -b recovery-$(date +%Y-%m-%d)
EOF

echo "📝 Recovery info saved to .ai/last-backup-info.txt"