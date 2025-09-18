#!/bin/bash

# 🦀 renvsubst - Rust envsubst implementation examples
# This script demonstrates the functionality of the envsubst utility

set -e

echo "🦀 renvsubst Examples"
echo "===================="
echo

# Build the project first
echo "🔨 Building renvsubst..."
make build > /dev/null 2>&1
echo "✅ Build complete"
echo

# Set some example environment variables
export GREETING="Hello"
export NAME="World"
export CONFIG_FILE="/etc/myapp.conf"
export DEBUG_MODE="true"

echo "📋 Environment variables set:"
echo "  GREETING=$GREETING"
echo "  NAME=$NAME"
echo "  CONFIG_FILE=$CONFIG_FILE"
echo "  DEBUG_MODE=$DEBUG_MODE"
echo

echo "🔄 Example 1: Basic substitution"
echo "Input: 'Welcome \$NAME! \${GREETING} from envsubst.'"
echo 'Welcome $NAME! ${GREETING} from envsubst.' | ./target/release/envsubst
echo

echo "🔄 Example 2: Template file processing"
cat > /tmp/template.txt << 'EOF'
Application Configuration
========================
Greeting: $GREETING
Name: ${NAME}
Config File: $CONFIG_FILE
Debug Mode: ${DEBUG_MODE}
User: $USER
Home: ${HOME}
EOF

echo "Template file content:"
cat /tmp/template.txt
echo
echo "After processing:"
./target/release/envsubst < /tmp/template.txt
echo

echo "🔄 Example 3: Selective substitution"
echo "Only substituting GREETING and NAME variables:"
echo 'App: $GREETING ${NAME}, Config: $CONFIG_FILE, Debug: ${DEBUG_MODE}' | ./target/release/envsubst '$GREETING ${NAME}'
echo

echo "🔄 Example 4: List variables in a string"
echo "Variables in 'Config: \$CONFIG_FILE, Debug: \${DEBUG_MODE}, User: \$USER':"
./target/release/envsubst --variables 'Config: $CONFIG_FILE, Debug: ${DEBUG_MODE}, User: $USER'
echo

echo "🔄 Example 5: List variables from stdin"
echo "Variables in template file:"
./target/release/envsubst --variables < /tmp/template.txt
echo

echo "🔄 Example 6: Undefined variables (substituted with empty string)"
echo "Input: 'Value: \$UNDEFINED_VAR (should be empty)'"
echo 'Value: $UNDEFINED_VAR (should be empty)' | ./target/release/envsubst
echo

# Clean up
rm -f /tmp/template.txt
unset GREETING NAME CONFIG_FILE DEBUG_MODE

echo "✅ All examples completed!"
