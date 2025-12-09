# Docker / Rancher Desktop Configuration Notes

## Current State (Phase 1)

The Docker MCP server is currently configured with the standard Docker socket path:

```bash
export DOCKER_HOST="unix:///var/run/docker.sock"
```

This configuration is included in all context profiles using:

```json
{
  "docker": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-docker"],
    "env": {
      "DOCKER_HOST": "${DOCKER_HOST}"
    }
  }
}
```

## Known Issue

**You are using Rancher Desktop, which uses a different socket location.**

Rancher Desktop typically uses one of these socket paths:
- `unix://$HOME/.rd/docker.sock`
- `unix://$HOME/.docker/run/docker.sock`
- Via `rdctl` command for socket discovery

## Phase 2 Configuration Updates

When ready to fix Docker integration:

### 1. Find Your Rancher Desktop Socket

```bash
# Check Rancher Desktop settings
rdctl list-settings | grep socketVMNet

# Or manually locate the socket
ls -la ~/.rd/docker.sock
ls -la ~/.docker/run/docker.sock
```

### 2. Update Environment Files

Edit each `profiles/*.env` file and update the `DOCKER_HOST`:

```bash
# Example for Rancher Desktop
export DOCKER_HOST="unix://$HOME/.rd/docker.sock"
```

### 3. Test Docker Access

After updating and switching contexts:

```bash
# Switch to work context
claude-context work

# In Claude, test Docker access
docker ps
docker images
```

### 4. Alternative: Use Rancher Desktop CLI

If the socket path changes frequently, you could create a wrapper script:

```bash
#!/bin/bash
# ~/bin/docker-rd
exec rdctl shell docker "$@"
```

Then update the MCP config to use this wrapper:

```json
{
  "docker": {
    "command": "/Users/jeff/bin/docker-rd",
    "args": ["version"]
  }
}
```

## Platform-Specific Notes

### macOS (Your Platform)

Rancher Desktop on macOS typically uses:
- Socket: `~/.rd/docker.sock`
- CLI: `rdctl` for Rancher Desktop control
- Kubernetes: Can enable/disable in Rancher Desktop settings

### Configuration Check

To verify your current Rancher Desktop configuration:

```bash
rdctl list-settings
```

Look for:
- `application.pathManagementStrategy`
- `virtualMachine.socketVMNet`
- `kubernetes.enabled`

## Recommended Phase 2 Approach

1. **Determine socket path** using `rdctl` or manual inspection
2. **Update ALL environment files** with correct path:
   - `profiles/work.env`
   - `profiles/personal.env`
   - `profiles/family.env`
   - `profiles/honorflight.env`
3. **Test in each context** to ensure Docker MCP server works
4. **Document the configuration** in this file for future reference

## Testing Docker MCP Server

After configuration:

1. Switch to a context: `claude-context work`
2. Open Claude Desktop
3. Ask Claude to list Docker containers
4. Ask Claude to inspect a specific container
5. Ask Claude to check Docker images

Expected functionality:
- List containers and images
- Inspect container details
- View logs
- Check container status
- Network inspection

## Future Improvements

Consider these enhancements:

1. **Auto-detect socket**: Script to automatically find and configure Docker socket
2. **Health check**: Verify Docker connectivity before switching contexts
3. **Fallback logic**: Try multiple socket paths if one fails
4. **Rancher-specific tools**: Add MCP servers for Rancher-specific operations

## Resources

- [Rancher Desktop Documentation](https://docs.rancherdesktop.io/)
- [Docker MCP Server](https://github.com/modelcontextprotocol/servers/tree/main/src/docker)
- [rdctl CLI Reference](https://docs.rancherdesktop.io/references/rdctl-command-reference)

## Status

- [ ] Phase 1: Using default Docker socket (non-functional with Rancher Desktop)
- [ ] Phase 2: TODO - Update to Rancher Desktop socket path
- [ ] Phase 2: TODO - Test Docker MCP server functionality
- [ ] Phase 2: TODO - Document working configuration

Last Updated: December 2024
