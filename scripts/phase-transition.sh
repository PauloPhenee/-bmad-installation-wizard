#!/bin/bash

# Phase Transition Script for BMAD Installer Development
# Usage: ./scripts/phase-transition.sh [1-to-2|2-to-3|3-to-main]

set -e

TRANSITION_TYPE=$1

if [[ -z $TRANSITION_TYPE ]]; then
    echo "❌ Usage: $0 [1-to-2|2-to-3|3-to-main]"
    echo ""
    echo "Available transitions:"
    echo "  1-to-2    : Phase 1 (Foundation) → Phase 2 (Implementation)"
    echo "  2-to-3    : Phase 2 (Implementation) → Phase 3 (Integration)"
    echo "  3-to-main : Phase 3 (Integration) → Main (Release)"
    exit 1
fi

# Ensure clean working directory
if [[ -n $(git status --porcelain) ]]; then
    echo "⚠️  You have uncommitted changes. Please commit them first:"
    git status --short
    exit 1
fi

case $TRANSITION_TYPE in
    "1-to-2")
        echo "🔄 Transitioning: Phase 1 → Phase 2"
        echo "📋 Validating Phase 1 completion..."

        # Switch to phase 1 branch
        git checkout phase-1-foundation

        # Validate Phase 1 is complete
        echo "🧪 Running basic validation..."
        if [[ -f package.json ]]; then
            npm install --silent
            if command -v npm run test:quick &> /dev/null; then
                npm run test:quick
            fi
        fi

        # Create Phase 2 branch
        echo "🌿 Creating phase-2-implementation branch..."
        git checkout -b phase-2-implementation
        git push origin phase-2-implementation

        # Tag Phase 1 completion
        git tag phase-1-complete
        git push origin phase-1-complete

        # Create feature branches for parallel development
        echo "🔀 Creating feature branches for parallel development..."
        git checkout -b feature/backend-core
        git push origin feature/backend-core

        git checkout phase-2-implementation
        git checkout -b feature/frontend-ui
        git push origin feature/frontend-ui

        git checkout phase-2-implementation
        git checkout -b feature/testing-framework
        git push origin feature/testing-framework

        # Return to main Phase 2 branch
        git checkout phase-2-implementation

        echo "✅ Phase 1 → Phase 2 transition complete!"
        echo "🚀 Ready for parallel development:"
        echo "   Terminal 1: git checkout feature/backend-core"
        echo "   Terminal 2: git checkout feature/frontend-ui"
        echo "   Terminal 3: git checkout feature/testing-framework"
        ;;

    "2-to-3")
        echo "🔄 Transitioning: Phase 2 → Phase 3"
        echo "📋 Integrating Phase 2 feature branches..."

        # Switch to phase 2 integration branch
        git checkout phase-2-implementation

        # Merge all feature branches
        echo "🔀 Merging feature/backend-core..."
        git merge feature/backend-core --no-ff -m "integrate: backend development complete"

        echo "🔀 Merging feature/frontend-ui..."
        git merge feature/frontend-ui --no-ff -m "integrate: frontend development complete"

        echo "🔀 Merging feature/testing-framework..."
        git merge feature/testing-framework --no-ff -m "integrate: testing framework complete"

        # Validate Phase 2 integration
        echo "🧪 Running integration validation..."
        if [[ -f package.json ]]; then
            npm install --silent
            if command -v npm run test &> /dev/null; then
                npm run test
            fi
            if command -v npm run build &> /dev/null; then
                npm run build
            fi
        fi

        # Create Phase 3 branch
        echo "🌿 Creating phase-3-integration branch..."
        git checkout -b phase-3-integration
        git push origin phase-3-integration

        # Tag Phase 2 completion
        git tag phase-2-complete
        git push origin phase-2-complete

        echo "✅ Phase 2 → Phase 3 transition complete!"
        echo "🔧 Ready for integration phase - use single CLI workflow"
        ;;

    "3-to-main")
        echo "🔄 Transitioning: Phase 3 → Main (Release)"
        echo "📋 Preparing for release..."

        # Switch to phase 3 branch
        git checkout phase-3-integration

        # Final validation
        echo "🧪 Running final validation..."
        if [[ -f package.json ]]; then
            npm install --silent
            if command -v npm run test &> /dev/null; then
                npm run test
            fi
            if command -v npm run build &> /dev/null; then
                npm run build
            fi
            if command -v npm run package &> /dev/null; then
                npm run package
            fi
        fi

        # Get version for tag
        VERSION=$(node -p "require('./package.json').version" 2>/dev/null || echo "1.0.0")

        # Merge to main
        echo "🔀 Merging to main branch..."
        git checkout main
        git merge phase-3-integration --no-ff -m "release: BMAD Installation Wizard v$VERSION"

        # Create release tag
        git tag "v$VERSION"
        git push origin main "v$VERSION"

        # Tag Phase 3 completion
        git tag phase-3-complete
        git push origin phase-3-complete

        echo "✅ Phase 3 → Main transition complete!"
        echo "🎉 Release v$VERSION is ready!"
        echo "📦 Tagged as: v$VERSION"
        ;;

    *)
        echo "❌ Invalid transition type: $TRANSITION_TYPE"
        echo "Valid options: 1-to-2, 2-to-3, 3-to-main"
        exit 1
        ;;
esac

echo ""
echo "📝 Transition logged to .ai/transition-log.txt"

# Log the transition
cat >> ".ai/transition-log.txt" << EOF
$(date): Completed transition $TRANSITION_TYPE
From: $(git describe --tags --abbrev=0 2>/dev/null || echo "initial")
To: $(git branch --show-current)
Commit: $(git rev-parse --short HEAD)

EOF