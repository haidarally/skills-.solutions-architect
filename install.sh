#!/bin/bash

set -e

echo "Solutions Architect Skills Installer"
echo ""

if [ -d ".solutions-architect" ]; then
  echo "INFO: .solutions-architect directory already exists, skipping clone"
else
  echo "Cloning .solutions-architect repository..."
  if ! git clone https://github.com/haidarally/skills-.solutions-architect .solutions-architect > /dev/null 2>&1; then
    echo "ERROR: Failed to clone repository. Check your internet connection."
    exit 1
  fi
fi

echo ""
echo "Select your platform:"
echo "1) Copilot CLI (copilot)"
echo "2) GitHub Copilot (VSCode/IDE)"
echo "3) Claude Code"
echo ""
read -p "Choice [1-3]: " choice </dev/tty

case $choice in
  1)
    echo "Installing for Copilot CLI..."
    mkdir -p .claude/skills/
    cp -r .solutions-architect/skills/* .claude/skills/
    echo "DONE: Skills copied to .claude/skills/"
    echo "DONE: Use with: @architecture-review"
    echo ""
    echo "To start: copilot"
    ;;
  2)
    echo "Installing for GitHub Copilot (VSCode/IDE)..."
    mkdir -p .claude/skills/ .github/ .github/prompts/

    cp -r .solutions-architect/skills/* .claude/skills/

    if [ -f ".github/copilot-instructions.md" ]; then
      echo "WARNING: .github/copilot-instructions.md already exists"
      read -p "Overwrite? [y/N]: " overwrite </dev/tty
      if [ "$overwrite" != "y" ] && [ "$overwrite" != "Y" ]; then
        echo "Skipped."
        exit 0
      fi
    fi

    cp .solutions-architect/skills/comprehensive-architecture-audit/SKILL.md .github/copilot-instructions.md
    cp .solutions-architect/prompts/*.prompt.md .github/prompts/ 2>/dev/null || true

    echo "DONE: Instructions copied to .github/copilot-instructions.md"
    echo "DONE: Skills copied to .claude/skills/"
    echo "DONE: Prompts copied to .github/prompts/"
    echo "DONE: Use skills with: @architecture-review"
    echo "DONE: Use prompts with: /generate_architecture_report"
    ;;
  3)
    echo "Installing for Claude Code..."
    mkdir -p .claude/commands/ .claude/skills/

    cp -r .solutions-architect/skills/* .claude/skills/

    if [ -f ".claude/commands/architect.md" ]; then
      echo "WARNING: .claude/commands/architect.md already exists"
      read -p "Overwrite? [y/N]: " overwrite </dev/tty
      if [ "$overwrite" != "y" ] && [ "$overwrite" != "Y" ]; then
        echo "Skipped."
        exit 0
      fi
    fi

    cp .solutions-architect/skills/comprehensive-architecture-audit/SKILL.md .claude/commands/architect.md
    echo "DONE: Command copied to .claude/commands/architect.md"
    echo "DONE: Skills copied to .claude/skills/"
    echo "DONE: Run with: /architect"
    echo ""
    echo "To start: claude"
    ;;
  *)
    echo "ERROR: Invalid choice"
    exit 1
    ;;
esac

echo ""
echo "Installation complete!"
