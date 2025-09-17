# Git Workflow Strategy for BMAD Installer Multi-Agent Development

## 🎯 Core Principle: Safe Daily Backups + Phase-Based Branching

Our git strategy balances **safety** (daily backup branches) with **collaboration** (phase-based workflow) to handle potential AI hallucinations and multi-agent coordination.

---

## 📋 Branching Strategy

### **Main Branch Structure:**
```
main
├── phase-1-foundation
├── phase-2-implementation
│   ├── feature/backend-core
│   ├── feature/frontend-ui
│   └── feature/testing-framework
└── phase-3-integration
```

### **Daily Backup Strategy:**
```
Daily backup branches (never deleted):
├── backup/2024-01-15-phase1-day1
├── backup/2024-01-16-phase1-day2
├── backup/2024-01-17-phase2-day1
├── backup/2024-01-18-phase2-day2
└── backup/2024-01-19-phase2-day3
```

---

## 🚀 Phase-Specific Git Workflows

### **Phase 1: Foundation (Single CLI) - Days 1-2**

#### **Branch Strategy:**
```bash
# Start Phase 1
git checkout main
git pull origin main
git checkout -b phase-1-foundation

# Daily work pattern
git checkout -b backup/$(date +%Y-%m-%d)-phase1-day1
# Work with architect agent
git add -A && git commit -m "architect: project structure and IPC design"

# Switch to dev agent (same day)
git add -A && git commit -m "dev: basic Electron setup and IPC implementation"

# End of day - push backup
git push origin backup/$(date +%Y-%m-%d)-phase1-day1
```

#### **Commit Strategy:**
- **Hourly commits** during agent work
- **Agent-specific commit messages**: `architect:`, `dev:`, `test:`
- **Daily backup branch** push at end of each day
- **Merge to main** only at end of Phase 1

### **Phase 2: Implementation (Multi-CLI) - Days 3-7**

#### **Branch Strategy:**
```bash
# Start Phase 2 from completed Phase 1
git checkout phase-1-foundation
git checkout -b phase-2-implementation

# Create feature branches for parallel work
git checkout -b feature/backend-core      # Terminal 1 - dev agent
git checkout -b feature/frontend-ui       # Terminal 2 - frontend-dev agent
git checkout -b feature/testing-framework # Terminal 3 - test agent
```

#### **Parallel Development Workflow:**

**Terminal 1 (Backend Development):**
```bash
git checkout feature/backend-core
# Work with dev agent
git add -A && git commit -m "dev: installation workflow implementation"
git add -A && git commit -m "dev: platform-specific handlers for Windows"

# Daily backup
git checkout -b backup/$(date +%Y-%m-%d)-backend-dev
git push origin backup/$(date +%Y-%m-%d)-backend-dev
```

**Terminal 2 (Frontend Development):**
```bash
git checkout feature/frontend-ui
# Work with frontend-dev agent
git add -A && git commit -m "frontend-dev: React components and state management"
git add -A && git commit -m "frontend-dev: progress UI and user workflows"

# Daily backup
git checkout -b backup/$(date +%Y-%m-%d)-frontend-dev
git push origin backup/$(date +%Y-%m-%d)-frontend-dev
```

**Terminal 3 (Testing):**
```bash
git checkout feature/testing-framework
# Work with test agent
git add -A && git commit -m "test: Jest setup and API service tests"
git add -A && git commit -m "test: integration test framework"

# Daily backup
git checkout -b backup/$(date +%Y-%m-%d)-testing-dev
git push origin backup/$(date +%Y-%m-%d)-testing-dev
```

#### **Daily Integration Sync:**
```bash
# End of each day - merge feature branches
git checkout phase-2-implementation
git merge feature/backend-core --no-ff -m "integrate: backend development day X"
git merge feature/frontend-ui --no-ff -m "integrate: frontend development day X"
git merge feature/testing-framework --no-ff -m "integrate: testing development day X"

# Create daily integrated backup
git checkout -b backup/$(date +%Y-%m-%d)-phase2-integrated
git push origin backup/$(date +%Y-%m-%d)-phase2-integrated
```

### **Phase 3: Integration (Single CLI) - Days 8-14**

#### **Branch Strategy:**
```bash
# Start Phase 3 from Phase 2 integration
git checkout phase-2-implementation
git checkout -b phase-3-integration

# Single CLI workflow with frequent commits
# Work with dev → test → devops → docs sequence
```

#### **Integration Workflow:**
```bash
# Each agent session
git add -A && git commit -m "dev: component integration and conflict resolution"
git add -A && git commit -m "test: comprehensive testing and quality gates"
git add -A && git commit -m "devops: packaging and distribution setup"

# Daily backups continue
git checkout -b backup/$(date +%Y-%m-%d)-phase3-integration
git push origin backup/$(date +%Y-%m-%d)-phase3-integration
```

---

## 🛡️ Safety & Recovery Protocols

### **Hallucination Recovery:**
```bash
# If agent produces bad code, recover from last good commit
git log --oneline -10
git reset --hard [last-good-commit-hash]

# Or recover from daily backup
git checkout backup/2024-01-15-phase1-day1
git checkout -b recovery-$(date +%Y-%m-%d)
```

### **Daily Backup Protocol:**
```bash
# Script to run at end of each day
#!/bin/bash
DATE=$(date +%Y-%m-%d)
PHASE=$(git branch --show-current | grep -o 'phase-[0-9]')
BACKUP_BRANCH="backup/${DATE}-${PHASE}-$(git rev-parse --short HEAD)"

git checkout -b $BACKUP_BRANCH
git push origin $BACKUP_BRANCH

echo "✅ Daily backup created: $BACKUP_BRANCH"
```

### **Multi-Terminal Sync Protocol:**
```bash
# Run every 2 hours during Phase 2
git add -A && git commit -m "checkpoint: [agent] work in progress"
git push origin [current-feature-branch]

# Check for conflicts with other terminals
git fetch origin
git status
```

---

## 📊 Commit Message Conventions

### **Agent-Specific Prefixes:**
- `architect:` - Technical design and architecture decisions
- `dev:` - Implementation and core development
- `frontend-dev:` - UI components and user experience
- `test:` - Testing infrastructure and validation
- `devops:` - Build systems and packaging
- `docs:` - Documentation updates
- `security:` - Security reviews and fixes

### **Type Prefixes:**
- `feat:` - New feature implementation
- `fix:` - Bug fixes
- `refactor:` - Code refactoring
- `test:` - Adding or updating tests
- `docs:` - Documentation changes
- `chore:` - Build process or auxiliary tool changes

### **Examples:**
```bash
git commit -m "architect: feat: design IPC communication architecture"
git commit -m "dev: feat: implement GitHub API service with caching"
git commit -m "frontend-dev: feat: create installation progress component"
git commit -m "test: test: add API service integration tests"
git commit -m "dev: fix: handle network timeout errors in download manager"
```

---

## 🔄 Phase Transition Protocols

### **Phase 1 → Phase 2 Transition:**
```bash
# Validate Phase 1 completion
git checkout phase-1-foundation
npm test  # Run basic tests
npm run build  # Ensure it builds

# Create Phase 2 starting point
git checkout -b phase-2-implementation
git push origin phase-2-implementation

# Tag the transition
git tag phase-1-complete
git push origin phase-1-complete
```

### **Phase 2 → Phase 3 Transition:**
```bash
# Final Phase 2 integration
git checkout phase-2-implementation
git merge feature/backend-core --no-ff
git merge feature/frontend-ui --no-ff
git merge feature/testing-framework --no-ff

# Validate integration
npm test
npm run build

# Create Phase 3 starting point
git checkout -b phase-3-integration
git tag phase-2-complete
git push origin phase-3-integration phase-2-complete
```

### **Final Release:**
```bash
# Phase 3 completion
git checkout phase-3-integration
npm test
npm run build
npm run package  # Create distribution packages

# Merge to main
git checkout main
git merge phase-3-integration --no-ff -m "release: BMAD Installation Wizard v1.0"
git tag v1.0.0
git push origin main v1.0.0
```

---

## 📁 Repository Structure

### **Initial Repository Setup:**
```
bmad-installation-wizard/
├── .github/
│   └── workflows/
│       └── ci.yml                 # Basic CI/CD
├── .gitignore                     # Node.js + Electron ignores
├── README.md                      # Project overview
├── HYBRID-EXECUTION-STRATEGY.md   # Development strategy
├── GIT-WORKFLOW-STRATEGY.md       # This file
├── package.json                   # Dependencies and scripts
├── .ai/                           # Agent coordination (tracked)
├── docs/                          # Documentation and planning
├── src/                           # Source code
├── build/                         # Build artifacts (ignored)
└── dist/                          # Distribution packages (ignored)
```

### **.gitignore Configuration:**
```gitignore
# Dependencies
node_modules/
npm-debug.log*

# Build outputs
build/
dist/
*.tgz

# Environment
.env
.env.local

# IDE
.vscode/
.idea/

# OS
.DS_Store
Thumbs.db

# Electron
out/

# Logs
*.log
```

---

## 🎯 Workflow Benefits

### **Safety Benefits:**
- **Daily backups** protect against hallucinations or major mistakes
- **Hourly commits** provide fine-grained recovery points
- **Never-deleted backup branches** ensure nothing is ever lost
- **Phase separation** isolates risks to specific development phases

### **Collaboration Benefits:**
- **Feature branches** enable true parallel development in Phase 2
- **Clear merge points** prevent conflicts between agents
- **Agent-specific commits** track who made what changes
- **Integration checkpoints** validate cross-agent compatibility

### **Development Benefits:**
- **Phase-based workflow** matches our hybrid execution strategy
- **Automated daily backups** reduce manual overhead
- **Clear transition protocols** ensure smooth phase handoffs
- **CI/CD integration** catches issues early

---

## 🚨 Emergency Procedures

### **Major Hallucination Recovery:**
1. **Stop immediately** - Don't commit bad code
2. **Identify last good state** - Check recent commits
3. **Create recovery branch** from last good commit
4. **Resume from backup** - Use daily backup if needed

### **Multi-Terminal Conflicts:**
1. **Pause all terminals** - Stop development
2. **Assess conflicts** - Check git status in each terminal
3. **Manual merge** - Resolve conflicts carefully
4. **Test integration** - Ensure everything still works
5. **Resume development** - Continue with fixed state

---

**🎉 This git workflow provides safety, collaboration, and development velocity for our hybrid multi-agent approach!**