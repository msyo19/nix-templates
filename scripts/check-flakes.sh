#!/usr/bin/env bash

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}🔍 $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if nix is available
if ! command -v nix &> /dev/null; then
    print_error "Nix is not installed or not in PATH"
    exit 1
fi

print_status "Starting Nix flake validation..."

# Check main flake
print_status "Checking main flake.nix..."
if nix flake check --no-build; then
    print_success "Main flake.nix is valid"
else
    print_error "Main flake.nix has issues"
    exit 1
fi

# Check all template directories
TEMPLATE_DIRS=("python-dev" "go-dev" "nodejs-dev" "bun-dev" "templates")

for dir in "${TEMPLATE_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        print_status "Checking $dir/flake.nix..."
        if cd "$dir" && nix flake check --no-build && cd - > /dev/null; then
            print_success "$dir/flake.nix is valid"
        else
            print_error "$dir/flake.nix has issues"
            exit 1
        fi
    else
        print_warning "Directory $dir not found"
    fi
done

# Test template generation
print_status "Testing template generation..."

TEST_TEMPLATES=("python" "go" "nodejs" "bun" "dev-shell")

for template in "${TEST_TEMPLATES[@]}"; do
    TEST_DIR="test-$template"
    print_status "Testing $template template..."
    
    if mkdir -p "$TEST_DIR" && cd "$TEST_DIR"; then
        if nix flake init -t "..#$template" && nix flake check --no-build; then
            print_success "$template template works correctly"
        else
            print_error "$template template has issues"
            cd ..
            rm -rf "$TEST_DIR"
            exit 1
        fi
        cd ..
        rm -rf "$TEST_DIR"
    else
        print_error "Failed to test $template template"
        exit 1
    fi
done

# Check formatting if nixpkgs-fmt is available
if command -v nixpkgs-fmt &> /dev/null; then
    print_status "Checking Nix formatting..."
    
    FORMAT_ISSUES=0
    while IFS= read -r -d '' file; do
        if ! nixpkgs-fmt --check "$file" > /dev/null 2>&1; then
            print_warning "Formatting issues in: $file"
            FORMAT_ISSUES=$((FORMAT_ISSUES + 1))
        fi
    done < <(find . -name "*.nix" -type f -print0)
    
    if [ $FORMAT_ISSUES -eq 0 ]; then
        print_success "All .nix files are properly formatted"
    else
        print_warning "$FORMAT_ISSUES files have formatting issues"
        print_status "Run 'nixpkgs-fmt' to fix formatting"
    fi
else
    print_warning "nixpkgs-fmt not found, skipping format check"
fi

# Show flake information
print_status "Flake information:"
nix flake show

print_status "Available templates:"
nix flake show --json | jq -r '.templates | to_entries[] | "  \(.key): \(.value.description)"' 2>/dev/null || echo "  (jq not available for JSON parsing)"

print_success "All checks completed successfully! 🎉"
