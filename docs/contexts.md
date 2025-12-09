# Context Descriptions

This document describes the purpose and configuration of each context in the MCP Context Manager.

## Overview

Contexts allow you to maintain separate MCP server configurations for different areas of work and life. Each context can have:

- **Shared servers**: Common tools available in all contexts (Obsidian, filesystem, GitHub, Docker)
- **Context-specific servers**: Specialized tools for specific work or projects
- **Environment variables**: Context-specific credentials and configuration
- **Workspace paths**: Different project directories and file access

## Available Contexts

### Personal Context

**Purpose**: Personal projects, learning, experimentation, and general AI assistance

**Use Cases**:
- Personal project development
- Learning and experimentation
- General knowledge work
- Personal notes and planning in Obsibrain
- Home automation projects
- AI/ML experiments

**Typical MCP Servers** (Phase 2+):
- Personal project repositories
- Home Assistant integration
- Local development tools
- Personal finance APIs
- Recipe and meal planning
- Smart home device control

**Environment Variables**:
```bash
OBSIDIAN_VAULT="/Users/jeff/Documents/Obsibrain"
REPO_ROOT="/Users/jeff/projects"
GITHUB_TOKEN="personal_github_token"
HOME_ASSISTANT_URL="http://homeassistant.local:8123"
```

**When to Use**: Default context for general AI assistance and personal tasks

---

### Work Context

**Purpose**: TechGrind development, cloud engineering, infrastructure management

**Use Cases**:
- TechGrind PaaS development
- Kubernetes cluster management (Dell infrastructure)
- AWS operations and deployment
- Infrastructure as code (Terraform)
- CI/CD pipeline management
- Database administration
- Container registry operations
- API development and testing

**Typical MCP Servers** (Phase 2+):
- AWS service operations (EC2, Lambda, RDS, S3)
- Kubernetes cluster access
- Terraform state management
- Docker registry operations
- PostgreSQL/database access for TechGrind
- Jenkins/CI CD systems
- Code analysis tools

**Environment Variables**:
```bash
OBSIDIAN_VAULT="/Users/jeff/Documents/Obsibrain"
REPO_ROOT="/Users/jeff/projects/work"
AWS_PROFILE="techgrind"
AWS_REGION="us-east-1"
KUBECONFIG="/Users/jeff/.kube/config-techgrind"
TECHGRIND_DB_URL="postgresql://localhost:5432/techgrind"
K8S_CLUSTER_NAME="dell-cluster"
```

**When to Use**: 
- Working on TechGrind platform
- Managing infrastructure
- DevOps operations
- Cloud architecture planning
- Technical documentation

---

### Family Context

**Purpose**: Family coordination, home management, shared resources

**Use Cases**:
- Family calendar management
- Shared shopping lists
- Meal planning
- Photo organization
- Home maintenance tracking
- Family trip planning
- Household budgeting
- Kids' schedules
- Home automation coordination

**Typical MCP Servers** (Phase 2+):
- Calendar APIs (family scheduling)
- Photo library management
- Shopping list services
- Home Assistant integration
- Recipe databases
- Family document management
- Location/tracking services (with privacy)

**Environment Variables**:
```bash
OBSIDIAN_VAULT="/Users/jeff/Documents/Obsibrain"
REPO_ROOT="/Users/jeff/projects/family"
CALENDAR_API_KEY="family_calendar_key"
HOME_ASSISTANT_URL="http://homeassistant.local:8123"
PHOTOS_LIBRARY_PATH="/Users/jeff/Pictures/Photos Library.photoslibrary"
```

**When to Use**:
- Planning family activities
- Managing household tasks
- Coordinating schedules
- Home automation setup
- Family documentation

---

### Honor Flight Context

**Purpose**: Greater St. Louis Honor Flight operations and national platform development

**Use Cases**:
- Flight Management System operations
- Veteran application processing
- Trip planning and logistics
- Communication with Veterans and guardians
- Database management
- Honor Flight mobile app development
- National platform architecture
- Grant writing and reporting
- Volunteer coordination
- Documentation and compliance

**Typical MCP Servers** (Phase 2+):
- Honor Flight PostgreSQL database
- Flight Management System API
- AWS Lambda functions (application processing)
- S3 bucket access (documents, photos)
- SendGrid/email services
- Twilio SMS integration
- Analytics and reporting
- Document generation
- Calendar integration (trip scheduling)

**Environment Variables**:
```bash
OBSIDIAN_VAULT="/Users/jeff/Documents/Obsibrain"
REPO_ROOT="/Users/jeff/projects/honorflight"
HONORFLIGHT_DB_URL="postgresql://localhost:5432/honorflight"
AWS_PROFILE="honorflight"
FMS_API_URL="https://fms.honorflight.local"
SENDGRID_API_KEY="honorflight_sendgrid_key"
HONORFLIGHT_S3_BUCKET="honorflight-assets"
HONORFLIGHT_APP_ENV="development"
```

**When to Use**:
- Working on Honor Flight projects
- Processing Veteran applications
- Trip planning and coordination
- Board presentations
- Grant applications
- Technical development for HonorFlight.app
- Database queries and reporting

---

## Shared Services (All Contexts)

These MCP servers are available in every context:

### Obsidian
- **Purpose**: Access to your Obsibrain knowledge management system
- **Why shared**: Your notes and knowledge base are relevant across all contexts
- **Configuration**: Points to `/Users/jeff/Documents/Obsibrain`

### Filesystem
- **Purpose**: Read and write files on your local system
- **Why shared**: File operations needed in all contexts
- **Configuration**: Access to home directory and context-specific repo paths

### GitHub
- **Purpose**: Repository access and operations
- **Why shared**: Code management needed across all projects
- **Configuration**: Uses personal access token from environment

### Docker
- **Purpose**: Container management and operations
- **Why shared**: Container operations needed for development across contexts
- **Configuration**: Uses Rancher Desktop (will be reconfigured in Phase 2)
- **Note**: Currently configured for standard Docker socket, needs Rancher Desktop path update

## Context Selection Guidelines

**Choose Personal** when:
- Not clearly tied to work, family, or Honor Flight
- Experimenting or learning
- General AI assistance
- Personal project work

**Choose Work** when:
- Anything related to TechGrind
- Cloud infrastructure tasks
- Kubernetes operations
- Professional development work
- Client projects

**Choose Family** when:
- Family scheduling or coordination
- Home management tasks
- Household planning
- Family-specific automation

**Choose Honor Flight** when:
- Anything related to Greater St. Louis Honor Flight
- National Honor Flight platform work
- Veteran application processing
- Honor Flight documentation
- Nonprofit operations

## Context Switching Best Practices

1. **Switch proactively**: Change context before starting work in a new area
2. **Check your context**: Use `claude-context status` to verify active context
3. **Complete tasks in one context**: Avoid switching mid-task unless necessary
4. **Use appropriate credentials**: Each context uses its own AWS profiles, database connections, etc.
5. **Keep contexts clean**: Don't mix personal and work credentials

## Future Context Ideas

Potential contexts to add:

- **Consulting**: For any consulting projects separate from TechGrind
- **Education**: If teaching or creating educational content
- **Research**: For deep research projects requiring specialized tools
- **Travel**: Trip planning with travel-specific APIs and tools
- **Health**: Personal health tracking and medical information management

## Adding Custom Contexts

To add a new context:

1. Create `profiles/yourcontext.json` based on an existing profile
2. Create `profiles/yourcontext.env.example` with required variables
3. Copy to `profiles/yourcontext.env` and configure
4. Update this documentation
5. Use `claude-context yourcontext` to activate

See [adding-servers.md](adding-servers.md) for details on adding MCP servers to contexts.
