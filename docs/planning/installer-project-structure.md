# BMAD Installation Wizard - Project Structure & Coordination

## Project Setup

```bash
# Create project structure
mkdir installer-project
cd installer-project

# Initialize BMAD
npx bmad-method install

# Create coordination structure
mkdir -p .ai
mkdir -p docs/{stories,qa/assessments,qa/gates,architecture}
mkdir -p src/{main,renderer,preload}
```

## Agent Coordination Files

### **1. .ai/agent-coordination.md** - Central coordination hub
```markdown
# Agent Coordination Hub

## Current Sprint Status
- **Week:** 1 of 6
- **Phase:** Foundation & Core
- **Milestone:** 1.1 - Development Environment

## Active Agents & Tasks
- 🏗️ **architect**: Designing project structure and IPC architecture
- 👨‍💻 **dev**: Waiting for architect handoff
- 🎨 **frontend-dev**: Preparing React setup plans
- 🧪 **test**: Creating test infrastructure plans

## Handoff Queue
1. **architect → dev**: Project structure decisions ready
2. **architect → frontend-dev**: Component architecture ready
3. **dev → test**: Core services ready for testing

## Blockers & Dependencies
- [ ] Node.js version decision (architect)
- [ ] IPC communication strategy (architect)
- [ ] React context design (frontend-dev needs architect input)

## Daily Standup (Virtual)
### Today's Focus
- architect: Complete Milestone 1.1 decisions
- dev: Review technical specs, prepare environment
- frontend-dev: Design React component hierarchy

### Tomorrow's Plan
- Begin Milestone 1.2 (API Services)
- architect → dev handoff
- Start parallel development streams
```

### **2. .ai/current-sprint.md** - Detailed progress tracking
```markdown
# Current Sprint: Week 1 - Foundation & Core

## Milestone 1.1: Development Environment (Days 1-2)

### 🏗️ architect Tasks
- [x] Technology stack decisions
- [ ] Project structure design
- [ ] IPC architecture design
- [ ] Integration patterns

### 👨‍💻 dev Tasks
- [ ] Initialize Electron project
- [ ] Configure build tools
- [ ] Set up IPC framework
- [ ] Test basic main/renderer communication

### 🎨 frontend-dev Tasks
- [ ] Set up React development environment
- [ ] Create basic component structure
- [ ] Design state management approach

### 🚀 devops Tasks
- [ ] Configure package.json
- [ ] Build scripts setup
- [ ] Development environment configuration

## Agent Communication Protocol

### Handoff Format
**From:** [Agent Name]
**To:** [Agent Name]
**Subject:** [What's being handed off]
**Status:** Ready/In Progress/Blocked
**Files:** [List of files to review]
**Notes:** [Key decisions, constraints, next steps]

### Status Updates
- **DONE**: Task completed, ready for handoff
- **IN_PROGRESS**: Currently working
- **BLOCKED**: Waiting for dependency
- **REVIEW**: Needs validation before proceeding
```

### **3. .ai/handoff-log.md** - Agent handoff history
```markdown
# Agent Handoff Log

## 2024-01-XX - architect → dev
**Subject:** Project structure and IPC architecture
**Status:** Ready
**Files:**
- docs/architecture/project-structure.md
- docs/architecture/ipc-design.md
**Notes:**
- Use Electron Builder for packaging
- Main/Renderer process separation confirmed
- Context API for React state management

## 2024-01-XX - dev → frontend-dev
**Subject:** Backend API contracts ready
**Status:** Ready
**Files:**
- src/main/services/api-contracts.ts
- docs/architecture/state-management.md
**Notes:**
- IPC events defined
- State shape documented
- Ready for React implementation
```

## Multi-Agent Execution Strategies

### **Strategy 1: Sequential with Quick Handoffs**
```bash
# 30-minute focused sessions per agent
/BMad:agents:architect
# [Work for 30 minutes, document decisions]

/BMad:agents:dev
# [Implement architect's decisions for 30 minutes]

/BMad:agents:frontend-dev
# [Build UI components for 30 minutes]

# Update coordination files between sessions
```

### **Strategy 2: Parallel Independent Streams**
```bash
# Terminal 1: Architecture & Planning
/BMad:agents:architect
# Focus on: Technical specifications, API design

# Terminal 2: Backend Development
/BMad:agents:dev
# Focus on: Core logic, installation management

# Terminal 3: Frontend Development
/BMad:agents:frontend-dev
# Focus on: UI components, user experience

# Sync every 2 hours via coordination files
```

### **Strategy 3: Daily Agent Rotation**
```bash
# Day 1: Foundation Day
Morning: /BMad:agents:architect (specs & design)
Afternoon: /BMad:agents:dev (infrastructure setup)

# Day 2: Implementation Day
Morning: /BMad:agents:dev (core features)
Afternoon: /BMad:agents:frontend-dev (UI development)

# Day 3: Integration Day
Morning: /BMad:agents:dev (backend completion)
Afternoon: /BMad:agents:test (testing setup)
```

## Agent Communication Best Practices

### **File-Based Communication:**

**Status Files:**
- `.ai/architect-status.md` - Current architecture decisions
- `.ai/dev-status.md` - Implementation progress
- `.ai/frontend-status.md` - UI development status
- `.ai/test-status.md` - Testing progress

**Handoff Files:**
- `docs/handoffs/architect-to-dev.md`
- `docs/handoffs/dev-to-frontend.md`
- `docs/handoffs/dev-to-test.md`

### **Coordination Commands:**

**Check Dependencies:**
```bash
# Before starting work
/BMad:agents:architect
# "Check .ai/agent-coordination.md and update my status"

/BMad:agents:dev
# "Review architect handoff and confirm ready to proceed"
```

**Update Status:**
```bash
# After completing milestone
/BMad:agents:dev
# "Update .ai/current-sprint.md with completed tasks and create handoff for frontend-dev"
```

## Efficiency Tips

### **Context Management:**
- Keep agent contexts focused and lean
- Use BMAD's context persistence between sessions
- Save/load agent state via coordination files

### **Minimize Context Switching:**
- Work in 1-2 hour focused blocks per agent
- Complete logical units before switching
- Always document handoff points

### **Parallel Work Identification:**
- UI design can happen parallel to backend API development
- Testing infrastructure can be built parallel to feature development
- Documentation can be written parallel to implementation

This structure allows multiple agents to work efficiently either in sequence or in parallel, with clear communication and minimal conflicts!