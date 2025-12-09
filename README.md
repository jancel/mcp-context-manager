# MCP Context Manager

A context-based MCP (Model Context Protocol) server configuration system for Claude Desktop, enabling seamless switching between work, personal, family, and project-specific environments.

## Overview

This system allows you to maintain separate MCP server configurations for different contexts (work, personal, family, Honor Flight, etc.) while sharing common services across all contexts.

## Features

- 🔄 **Context Switching**: Quickly switch between different MCP server configurations
- 🔗 **Shared Services**: Common MCP servers (Obsidian, filesystem, shell, GitHub, Docker) available in all contexts
- 🎯 **Context-Specific Servers**: Each context can define its own specialized MCP servers
- 🔒 **Environment Management**: Separate environment variables per context
- 📦 **Easy Installation**: Simple setup script with automatic backup

## Quick Start

### Installation

1. Clone this repository:
```bash
git clone https://github.com/YOUR-USERNAME/mcp-context-manager.git
cd mcp-context-manager
```

2. Run the installation script:
```bash
./install.sh
```

This will:
- Backup your existing Claude Desktop config
- Create the profile directory structure
- Install the context switcher to `~/bin`
- Set up the default (personal) context

3. Copy and configure your environment files:
```bash
cp profiles/work.env.example profiles/work.env
cp profiles/personal.env.example profiles/personal.env
cp profiles/family.env.example profiles/family.env
cp profiles/honorflight.env.example profiles/honorflight.env

# Edit each .env file with your actual paths and credentials
```

### Usage

Switch contexts using the `claude-context` command:

```bash
# Switch to work context
claude-context work

# Switch to Honor Flight context
claude-context honorflight

# Switch to personal context
claude-context personal

# Switch to family context
claude-context family

# Show current context
claude-context status
```

The script will:
1. Load context-specific environment variables
2. Activate the appropriate MCP configuration
3. Restart Claude Desktop

## Directory Structure

```
mcp-context-manager/
├── README.md
├── install.sh                          # Installation script
├── bin/
│   └── claude-context                  # Context switcher script
├── profiles/
│   ├── shared.json                     # Shared MCP servers
│   ├── work.json                       # Work context
│   ├── personal.json                   # Personal context
│   ├── family.json                     # Family context
│   ├── honorflight.json                # Honor Flight context
│   ├── work.env.example                # Environment template
│   ├── personal.env.example
│   ├── family.env.example
│   └── honorflight.env.example
└── docs/
    ├── adding-servers.md               # Guide for adding MCP servers
    └── contexts.md                     # Context descriptions
```

## Available Contexts

### Work
Infrastructure engineering, TechGrind development, cloud operations
- K8s cluster management
- AWS operations
- GitHub repositories
- Docker/Rancher Desktop

### Personal
Personal projects, home automation, AI experiments
- Local development
- Home infrastructure
- Personal notes and planning

### Family
Family scheduling, shared resources, home management
- Calendar integration
- Shared lists
- Home automation

### Honor Flight
Greater St. Louis Honor Flight operations and national platform development
- Honor Flight databases
- Flight Management System
- Application processing
- Communication systems

## Shared Services

The following MCP servers are available in **all contexts**:

- **Obsidian**: Access to your Obsibrain vault
- **Filesystem**: Local file operations
- **Shell**: Terminal/Zsh command execution
- **GitHub**: Repository access and operations
- **Docker**: Container management (via Rancher Desktop)

## Configuration

### Adding a New Context

1. Create a new profile JSON file in `profiles/`:
```bash
cp profiles/personal.json profiles/newcontext.json
```

2. Create an environment file:
```bash
cp profiles/personal.env.example profiles/newcontext.env
```

3. Edit both files with context-specific servers and variables

4. Use it:
```bash
claude-context newcontext
```

### Adding MCP Servers to a Context

Edit the context's JSON file in `profiles/` and add your server configuration:

```json
{
  "mcpServers": {
    "your-server": {
      "command": "node",
      "args": ["/path/to/your/mcp-server/index.js"],
      "env": {
        "API_KEY": "${YOUR_API_KEY}"
      }
    }
  }
}
```

See [docs/adding-servers.md](docs/adding-servers.md) for detailed instructions.

## Roadmap

### Phase 1 (Current)
- [x] Profile-based configuration system
- [x] Context switching script
- [x] Core shared services (Obsidian, filesystem, shell, GitHub, Docker)
- [ ] Complete environment templates

### Phase 2 (Next)
- [ ] Honor Flight specific MCP servers
- [ ] Work infrastructure servers (K8s, AWS, Terraform)
- [ ] Automated credential management

### Phase 3 (Future)
- [ ] Personal/family automation servers
- [ ] MCP server marketplace integration
- [ ] Hot-swapping without restart
- [ ] Web-based context dashboard

## Known Issues

- **Docker/Rancher Desktop**: Currently using standard Docker MCP configuration. Will need reconfiguration for Rancher Desktop socket location in Phase 2.
- **Context Switching**: Requires Claude Desktop restart. Working on hot-swap capability.

## Contributing

This is a personal configuration system made public for reference. Feel free to fork and adapt for your own use!

## License

MIT License - See LICENSE file for details

## Author

Jeff - Cloud Engineer, building TechGrind PaaS and Honor Flight national platform

## Resources

- [Model Context Protocol Documentation](https://modelcontextprotocol.io/)
- [Claude Desktop](https://claude.ai/download)
- [MCP Servers Repository](https://github.com/modelcontextprotocol/servers)
