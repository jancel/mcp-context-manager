# MCP Context Manager - Quick Start Guide

## What You Have

A complete Phase 1 MCP context management system ready to deploy to GitHub and use on your Mac.

## Next Steps

### 1. Move to Your Mac & Push to GitHub

Copy the repository to your Mac, then:

```bash
# Navigate to the repo
cd ~/mcp-context-manager

# Update git config with your actual email
# git config user.email "your-email@example.com"
# git config user.name "Jeff"

# Create GitHub repo and push
gh repo create mcp-context-manager --public --source=. --remote=origin
git push -u origin master
```

Or manually:
```bash
# Create a new repo on GitHub: https://github.com/new
# Name it: mcp-context-manager
# Keep it public
# Don't initialize with README (we have one)

# Add remote and pushWe'll just keep it this way.
git remote add origin https://github.com/YOUR-USERNAME/mcp-context-manager.git
git branch -M main  # Optional: rename master to main
git push -u origin main
```

### 2. Run Installation

```bash
cd ~/mcp-context-manager
./install.sh
```

This will:
- Backup your existing Claude config
- Install the `claude-context` command to `~/bin`
- Set up the default (personal) context
- Create necessary directories

### 3. Configure Your Environments

```bash
cd ~/mcp-context-manager/profiles

# Copy environment templates
cp personal.env.example personal.env
cp work.env.example work.env
cp family.env.example family.env
cp honorflight.env.example honorflight.env

# Edit each file with your actual values
# You'll need:
# - Your Obsidian vault path
# - GitHub personal access token
# - Docker socket path (Rancher Desktop)
# - Context-specific credentials
```

### 4. Find Your Rancher Desktop Socket

```bash
# Check Rancher Desktop settings
rdctl list-settings | grep socket

# Or look for the socket file
ls -la ~/.rd/docker.sock
ls -la ~/.docker/run/docker.sock
```

Update `DOCKER_HOST` in all your `.env` files with the correct path.

### 5. Test Context Switching

```bash
# Check current context
claude-context status

# Switch to work context
claude-context work

# List all contexts
claude-context list

# Switch to Honor Flight
claude-context honorflight
```

Each context switch will:
- Load environment variables
- Update Claude's MCP configuration
- Restart Claude Desktop

## What's Included

### Shared MCP Servers (All Contexts)
- ✅ **Obsidian**: Access to your Obsibrain vault
- ✅ **Filesystem**: Local file operations
- ✅ **GitHub**: Repository access
- ✅ **Docker**: Container management (needs Rancher Desktop config)

### Context Profiles
- ✅ **Work**: TechGrind, infrastructure, K8s
- ✅ **Personal**: Personal projects, learning
- ✅ **Family**: Family coordination, home management
- ✅ **Honor Flight**: GSL Honor Flight operations

### Scripts & Tools
- ✅ `claude-context`: Context switching command
- ✅ `install.sh`: One-time setup script
- ✅ Environment templates for all contexts
- ✅ Comprehensive documentation

### Documentation
- ✅ `README.md`: Project overview
- ✅ `docs/adding-servers.md`: Guide for adding MCP servers
- ✅ `docs/contexts.md`: Context descriptions and use cases
- ✅ `docs/docker-rancher-config.md`: Docker/Rancher Desktop setup notes

## Phase 2 Planning

When ready for Phase 2, you'll add:

### Work Context Servers
- AWS operations (EC2, Lambda, RDS)
- Kubernetes cluster management
- Terraform state access
- TechGrind database access
- Jenkins/CI CD integration

### Honor Flight Context Servers
- PostgreSQL database access
- Flight Management System API
- AWS Lambda functions
- S3 bucket access
- SendGrid/email integration
- Analytics and reporting

### Personal/Family Context Servers
- Home Assistant integration
- Calendar APIs
- Photo management
- Recipe databases
- Smart home controls

## Troubleshooting

### Context Switcher Not Found
Add `~/bin` to your PATH in `~/.zshrc`:
```bash
export PATH="$HOME/bin:$PATH"
```
Then: `source ~/.zshrc`

### Claude Desktop Won't Restart
Manually restart:
```bash
killall Claude
open -a "Claude"
```

### Environment Variables Not Loading
Check your `.env` file:
```bash
# Verify syntax
cat ~/mcp-context-manager/profiles/work.env

# Check for errors (should see your variables)
source ~/mcp-context-manager/profiles/work.env
env | grep OBSIDIAN
```

### Docker MCP Not Working
See `docs/docker-rancher-config.md` for Rancher Desktop configuration.

## Files to Keep Private

Your `.env` files contain credentials - they're already in `.gitignore`:
- `profiles/work.env`
- `profiles/personal.env`
- `profiles/family.env`
- `profiles/honorflight.env`

**Never commit these files!**

## Repository Structure

```
mcp-context-manager/
├── README.md                       # Project overview
├── LICENSE                         # MIT License
├── install.sh                      # Setup script
├── .gitignore                      # Excludes .env files
├── bin/
│   └── claude-context              # Context switcher
├── profiles/
│   ├── shared.json                 # Shared servers definition
│   ├── work.json                   # Work context
│   ├── personal.json               # Personal context
│   ├── family.json                 # Family context
│   ├── honorflight.json            # Honor Flight context
│   ├── *.env.example               # Environment templates
│   └── *.env                       # Your actual configs (not in git)
└── docs/
    ├── adding-servers.md           # MCP server guide
    ├── contexts.md                 # Context descriptions
    └── docker-rancher-config.md    # Docker setup notes
```

## Usage Examples

```bash
# Morning - starting work on TechGrind
claude-context work
# Now Claude has access to AWS, K8s, work repos

# Evening - personal project
claude-context personal
# Switched to personal GitHub token, project paths

# Weekend - planning Honor Flight trip
claude-context honorflight
# Access to HF database, FMS, communication tools

# Sunday - family coordination
claude-context family
# Family calendar, home automation, photos
```

## Getting Help

- Check `claude-context help` for usage
- Read documentation in `docs/`
- Check logs: `~/Library/Logs/Claude/`
- Ask Claude! Each context knows its purpose

## What's Next?

1. ✅ Complete Phase 1 installation
2. ⏸️ Test all contexts
3. ⏸️ Fix Docker/Rancher Desktop configuration
4. ⏸️ Plan Phase 2 server additions
5. ⏸️ Build context-specific MCP servers

You're ready to go! 🚀
