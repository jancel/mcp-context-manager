# Adding MCP Servers

This guide explains how to add new MCP servers to your context configurations.

## Understanding MCP Server Configuration

Each MCP server in your configuration follows this structure:

```json
{
  "mcpServers": {
    "server-name": {
      "command": "executable",
      "args": ["argument1", "argument2"],
      "env": {
        "ENV_VAR": "value"
      }
    }
  }
}
```

## Adding a Server to All Contexts

If you want a server available in all contexts, add it to `profiles/shared.json`:

```json
{
  "mcpServers": {
    "your-server": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-yourserver"],
      "env": {
        "API_KEY": "${YOUR_API_KEY}"
      }
    }
  }
}
```

Then, you'll need to add it to each context profile JSON file as well (work.json, personal.json, etc.) since we don't yet have auto-merging of the shared config.

## Adding a Server to a Specific Context

Edit the specific context's JSON file (e.g., `profiles/honorflight.json`):

```json
{
  "$schema": "https://github.com/anthropics/claude-desktop/blob/main/config_schema.json",
  "mcpServers": {
    // ... existing shared servers ...
    
    "honorflight-db": {
      "command": "node",
      "args": ["/path/to/honorflight-mcp-server/dist/index.js"],
      "env": {
        "DB_CONNECTION": "${HONORFLIGHT_DB_URL}",
        "DB_USER": "${HONORFLIGHT_DB_USER}",
        "DB_PASSWORD": "${HONORFLIGHT_DB_PASSWORD}"
      }
    }
  }
}
```

## Using Environment Variables

Environment variables in MCP configs use `${VAR_NAME}` syntax. These are resolved from:

1. The context's `.env` file (e.g., `profiles/honorflight.env`)
2. Your shell environment
3. System environment variables

### Example: Adding Environment Variables

1. Edit your context's `.env` file:
```bash
# profiles/honorflight.env
export HONORFLIGHT_DB_URL="postgresql://localhost:5432/honorflight"
export HONORFLIGHT_API_KEY="your-api-key-here"
```

2. Reference them in the JSON config:
```json
{
  "honorflight-api": {
    "command": "node",
    "args": ["./honorflight-api-server.js"],
    "env": {
      "DATABASE_URL": "${HONORFLIGHT_DB_URL}",
      "API_KEY": "${HONORFLIGHT_API_KEY}"
    }
  }
}
```

## Common MCP Server Types

### Official MCP Servers (via npx)

```json
{
  "filesystem": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-filesystem", "/path/to/directory"]
  },
  "github": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-github"],
    "env": {
      "GITHUB_PERSONAL_ACCESS_TOKEN": "${GITHUB_TOKEN}"
    }
  },
  "postgres": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-postgres", "${DB_URL}"]
  }
}
```

### Custom Node.js MCP Servers

```json
{
  "custom-server": {
    "command": "node",
    "args": ["/path/to/your/server/index.js"],
    "env": {
      "CONFIG_PATH": "/path/to/config.json"
    }
  }
}
```

### Python MCP Servers

```json
{
  "python-server": {
    "command": "python3",
    "args": ["/path/to/your/server/main.py"],
    "env": {
      "PYTHONPATH": "/path/to/dependencies"
    }
  }
}
```

### Using uvx (Python package runner)

```json
{
  "mcp-server-fetch": {
    "command": "uvx",
    "args": ["mcp-server-fetch"]
  }
}
```

## Available Official MCP Servers

Here are some useful official MCP servers you might want to add:

- `@modelcontextprotocol/server-filesystem` - File system operations
- `@modelcontextprotocol/server-github` - GitHub repository access
- `@modelcontextprotocol/server-postgres` - PostgreSQL database access
- `@modelcontextprotocol/server-sqlite` - SQLite database access
- `@modelcontextprotocol/server-docker` - Docker container management
- `@modelcontextprotocol/server-kubernetes` - Kubernetes cluster management
- `@modelcontextprotocol/server-aws` - AWS service operations
- `@modelcontextprotocol/server-brave-search` - Web search
- `@modelcontextprotocol/server-fetch` - HTTP requests
- `@modelcontextprotocol/server-obsidian` - Obsidian vault access

## Testing Your Configuration

After adding a server:

1. Switch to the appropriate context:
```bash
claude-context work
```

2. Open Claude Desktop and verify the server appears in the available tools

3. Test the server's functionality

## Troubleshooting

### Server Not Appearing

- Check for JSON syntax errors (trailing commas, missing quotes)
- Verify the command path is correct
- Ensure environment variables are defined in the `.env` file
- Check Claude Desktop logs: `~/Library/Logs/Claude/`

### Environment Variables Not Resolving

- Make sure the `.env` file is properly sourced
- Use `claude-context status` to verify the active context
- Check variable names match exactly (case-sensitive)

### Permission Errors

- Ensure server executables have proper permissions
- For Node.js servers: verify npm packages are installed
- For Python servers: check virtual environment activation

## Best Practices

1. **Keep shared servers in sync** - When updating shared.json, update all context files
2. **Use environment variables** - Never hardcode credentials in JSON files
3. **Test incrementally** - Add one server at a time and test
4. **Document custom servers** - Add comments in your `.env` files
5. **Version control** - Commit your changes but exclude `.env` files

## Examples by Context

### Work Context Additions

```json
{
  "aws-operations": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-aws"],
    "env": {
      "AWS_PROFILE": "${AWS_PROFILE}",
      "AWS_REGION": "${AWS_REGION}"
    }
  },
  "kubernetes": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-kubernetes"],
    "env": {
      "KUBECONFIG": "${KUBECONFIG}"
    }
  }
}
```

### Honor Flight Context Additions

```json
{
  "honorflight-postgres": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-postgres", "${HONORFLIGHT_DB_URL}"]
  },
  "honorflight-s3": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-aws"],
    "env": {
      "AWS_PROFILE": "honorflight",
      "AWS_REGION": "us-east-1"
    }
  }
}
```

## Future Improvements

This system will be enhanced with:

- Automatic merging of shared.json into context configs
- MCP server discovery and installation tools
- Validation scripts for configuration files
- Hot-reloading without Claude Desktop restart
