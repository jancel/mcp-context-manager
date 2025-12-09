#!/bin/bash

# MCP Context Manager - Installation Script
# Sets up the MCP context management system

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_header() {
    echo ""
    echo "╔════════════════════════════════════════╗"
    echo "║   MCP Context Manager Installation     ║"
    echo "╚════════════════════════════════════════╝"
    echo ""
}

# Configuration
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
CONFIG_DIR="$HOME/.config/claude"
BIN_DIR="$HOME/bin"

print_header

# Step 1: Create directories
print_info "Creating necessary directories..."
mkdir -p "$CONFIG_DIR"
mkdir -p "$BIN_DIR"
print_success "Directories created"

# Step 2: Backup existing configuration
if [ -f "$CONFIG_DIR/claude_desktop_config.json" ] && [ ! -L "$CONFIG_DIR/claude_desktop_config.json" ]; then
    BACKUP_FILE="$CONFIG_DIR/claude_desktop_config.json.backup.$(date +%Y%m%d_%H%M%S)"
    print_info "Backing up existing Claude config to $BACKUP_FILE"
    cp "$CONFIG_DIR/claude_desktop_config.json" "$BACKUP_FILE"
    print_success "Backup created"
else
    print_info "No existing config to backup (or already using symlink)"
fi

# Step 3: Install the context switcher
print_info "Installing claude-context command..."
if [ -f "$BIN_DIR/claude-context" ]; then
    print_warning "claude-context already exists, replacing..."
    rm -f "$BIN_DIR/claude-context"
fi
cp "$SCRIPT_DIR/bin/claude-context" "$BIN_DIR/claude-context"
chmod +x "$BIN_DIR/claude-context"
print_success "claude-context installed to $BIN_DIR"

# Step 4: Check if ~/bin is in PATH
if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
    print_warning "$BIN_DIR is not in your PATH"
    print_info "Add the following to your ~/.zshrc or ~/.bashrc:"
    echo ""
    echo "    export PATH=\"\$HOME/bin:\$PATH\""
    echo ""
fi

# Step 5: Create default symlink (personal context)
print_info "Setting up default context (personal)..."
rm -f "$CONFIG_DIR/claude_desktop_config.json"
ln -s "$SCRIPT_DIR/profiles/personal.json" "$CONFIG_DIR/claude_desktop_config.json"
echo "personal" > "$CONFIG_DIR/.current_context"
print_success "Default context set to 'personal'"

# Step 6: Check for environment files
print_info "Checking environment configuration..."
NEED_ENV_SETUP=false
for context in work personal family honorflight; do
    if [ ! -f "$SCRIPT_DIR/profiles/$context.env" ]; then
        NEED_ENV_SETUP=true
        print_warning "Missing: profiles/$context.env"
    fi
done

if [ "$NEED_ENV_SETUP" = true ]; then
    echo ""
    print_warning "Environment files need to be configured!"
    print_info "Next steps:"
    echo "  1. Copy environment templates:"
    echo "     cd $SCRIPT_DIR"
    echo "     cp profiles/personal.env.example profiles/personal.env"
    echo "     cp profiles/work.env.example profiles/work.env"
    echo "     cp profiles/family.env.example profiles/family.env"
    echo "     cp profiles/honorflight.env.example profiles/honorflight.env"
    echo ""
    echo "  2. Edit each .env file with your actual paths and credentials"
    echo "     (Use your favorite editor: vim, nano, code, etc.)"
    echo ""
fi

# Step 7: Installation complete
echo ""
print_success "Installation complete!"
echo ""
print_info "Usage:"
echo "  claude-context work          # Switch to work context"
echo "  claude-context honorflight   # Switch to Honor Flight context"
echo "  claude-context personal      # Switch to personal context"
echo "  claude-context status        # Show current context"
echo "  claude-context list          # List all contexts"
echo ""
print_info "Current context: personal"
echo ""

# Optional: Open Claude Desktop
read -p "Would you like to open Claude Desktop now? (y/N) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_info "Opening Claude Desktop..."
    open -a "Claude" 2>/dev/null || print_warning "Could not open Claude Desktop automatically"
fi

echo ""
print_success "Setup complete! Enjoy using MCP Context Manager."
echo ""
