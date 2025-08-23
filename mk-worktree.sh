#!/bin/bash

set -e  # Exit on any command failure

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Function to cleanup on failure
cleanup_on_failure() {
    if [ -d "$WORKTREE_PATH" ] && [ "$WORKTREE_CREATED" = "true" ]; then
        log_warn "Cleaning up partially created worktree..."
        git worktree remove --force "$WORKTREE_PATH" 2>/dev/null || true
        rm -rf "$WORKTREE_PATH" 2>/dev/null || true
    fi
}

# Set trap to cleanup on failure
trap cleanup_on_failure ERR

# Check if worktree name is provided
if [ -z "$1" ]; then
    log_error "Usage: $0 <worktree-name>"
    exit 1
fi

WORKTREE_NAME="$1"
WORKTREE_CREATED="false"

# Check if we're in a git repository
if ! git rev-parse --git-dir >/dev/null 2>&1; then
    log_error "Not in a git repository"
    exit 1
fi

# Get the repository name from the current directory
REPO_NAME=$(basename "$(git rev-parse --show-toplevel)")
WORKTREES_DIR="$HOME/code/worktrees"
WORKTREE_PATH="$WORKTREES_DIR/${REPO_NAME}-${WORKTREE_NAME}"

# Create worktrees directory if it doesn't exist
mkdir -p "$WORKTREES_DIR"

# Check if worktree already exists
if [ -d "$WORKTREE_PATH" ]; then
    log_warn "Worktree directory already exists: $WORKTREE_PATH"
    read -p "Do you want to remove it and recreate? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        log_info "Removing existing worktree..."
        git worktree remove --force "$WORKTREE_PATH" 2>/dev/null || true
        rm -rf "$WORKTREE_PATH"
    else
        log_info "Using existing worktree at: $WORKTREE_PATH"
        # Copy path to clipboard and exit
        if command -v pbcopy >/dev/null 2>&1; then
            echo "$WORKTREE_PATH" | pbcopy
            log_info "Path copied to clipboard (macOS)"
        fi
        echo "You can now cd into: $WORKTREE_PATH"
        exit 0
    fi
fi

# Create the git worktree
log_info "Creating git worktree..."
if git worktree add "$WORKTREE_PATH"; then
    WORKTREE_CREATED="true"
    log_info "Git worktree created successfully"
else
    log_error "Failed to create git worktree"
    exit 1
fi

# Function to safely copy files/directories with error handling
safe_copy() {
    local src="$1"
    local dest="$2"
    local description="$3"
    
    if [ ! -e "$src" ]; then
        log_warn "$description not found, skipping..."
        return 0
    fi
    
    log_info "Copying $description..."
    
    # Use rsync if available (better for handling permissions and large files)
    if command -v rsync >/dev/null 2>&1; then
        if rsync -av --exclude='.git' "$src" "$dest" 2>/dev/null; then
            log_info "Successfully copied $description using rsync"
            return 0
        else
            log_warn "rsync failed for $description, trying cp..."
        fi
    fi
    
    # Fallback to cp with error handling
    if cp -r "$src" "$dest" 2>/dev/null; then
        log_info "Successfully copied $description"
    else
        log_warn "Failed to copy $description (permission issues or other errors)"
        log_warn "You may need to manually copy or rebuild $description in the worktree"
    fi
}

# Copy shared Phoenix/Elixir files
log_info "Setting up shared development files..."

# Temporarily disable exit on error for file copying operations
set +e

# Copy SQLite database files
if ls *.db >/dev/null 2>&1; then
    for db_file in *.db; do
        if [ -f "$db_file" ]; then
            safe_copy "$db_file" "$WORKTREE_PATH/" "SQLite database file ($db_file)"
        fi
    done
fi

# Copy _build directory (compiled artifacts)
if [ -d "_build" ]; then
    safe_copy "_build" "$WORKTREE_PATH/" "_build directory (compiled artifacts)"
fi

# Copy deps directory (dependencies) - skip git objects that cause permission issues
if [ -d "deps" ]; then
    log_info "Copying deps directory (excluding git objects)..."
    if command -v rsync >/dev/null 2>&1; then
        if rsync -av --exclude='.git/' deps/ "$WORKTREE_PATH/deps/" 2>/dev/null; then
            log_info "Successfully copied deps directory using rsync"
        else
            log_warn "rsync failed for deps, trying alternative method..."
            # Create deps directory and copy non-git files
            mkdir -p "$WORKTREE_PATH/deps"
            find deps -type f ! -path '*/.git/*' -exec cp --parents {} "$WORKTREE_PATH/" \; 2>/dev/null || true
            find deps -type d ! -path '*/.git/*' -exec mkdir -p "$WORKTREE_PATH/{}" \; 2>/dev/null || true
            log_info "Copied deps directory (excluding git objects)"
        fi
    else
        log_warn "rsync not available, deps copying may have permission issues"
        safe_copy "deps" "$WORKTREE_PATH/" "deps directory"
    fi
fi

# Copy node_modules if it exists (for assets)
if [ -d "assets/node_modules" ]; then
    mkdir -p "$WORKTREE_PATH/assets"
    safe_copy "assets/node_modules" "$WORKTREE_PATH/assets/" "node_modules directory"
fi

# Re-enable exit on error
set -e

log_info "Worktree setup completed at: $WORKTREE_PATH"

# Copy path to clipboard (works on macOS, Linux with xclip, or WSL)
if command -v pbcopy >/dev/null 2>&1; then
    echo "$WORKTREE_PATH" | pbcopy
    log_info "Path copied to clipboard (macOS)"
elif command -v xclip >/dev/null 2>&1; then
    echo "$WORKTREE_PATH" | xclip -selection clipboard
    log_info "Path copied to clipboard (Linux)"
elif command -v clip.exe >/dev/null 2>&1; then
    echo "$WORKTREE_PATH" | clip.exe
    log_info "Path copied to clipboard (WSL)"
else
    log_warn "Clipboard utility not found - path not copied"
fi

echo "You can now cd into: $WORKTREE_PATH"

# Clear the trap since we succeeded
trap - ERR
