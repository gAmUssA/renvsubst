# renvsubst - Rust Environment Variable Substitution Utility

A Rust implementation of the `envsubst` command-line utility that substitutes environment variables in text.

## Installation

### From Source

```bash
git clone <repository-url>
cd renvsubst
cargo build --release
```

The binary will be available at `target/release/envsubst`.

### Install with Cargo

```bash
cargo install --path .
```

## Usage

```
envsubst [OPTION] [SHELL-FORMAT]
```

### Options

- `-v, --variables`: Output the variables occurring in SHELL-FORMAT
- `-h, --help`: Display help and exit  
- `-V, --version`: Output version information and exit

### Operation Modes

#### Normal Mode (Default)

In normal operation mode, standard input is copied to standard output, with references to environment variables of the form `$VARIABLE` or `${VARIABLE}` being replaced with the corresponding values.

```bash
# Substitute all environment variables from stdin
echo 'Hello $USER, your home is ${HOME}' | envsubst

# Substitute only specific variables mentioned in SHELL-FORMAT
echo 'Hello $USER, your home is ${HOME}' | envsubst '$USER'
```

#### Variables Mode (`-v` or `--variables`)

When `--variables` is used, standard input is ignored, and the output consists of the environment variables that are referenced in SHELL-FORMAT, one per line.

```bash
# List variables in a format string
envsubst --variables 'Hello $USER, your home is ${HOME}'
# Output:
# HOME
# USER

# List variables from stdin
echo 'Path: $PATH, User: $USER' | envsubst --variables
# Output:
# PATH
# USER
```

## Examples

### Basic Substitution

```bash
export NAME="World"
export GREETING="Hello"

echo '$GREETING ${NAME}!' | envsubst
# Output: Hello World!
```

### Template File Processing

```bash
# Create a template file
cat > template.txt << 'EOF'
Welcome $USER!
Your home directory is: ${HOME}
Current path: $PATH
EOF

# Process the template
envsubst < template.txt
```

### Selective Substitution

```bash
export USER="john"
export HOME="/home/john"
export PATH="/usr/bin:/bin"

# Only substitute USER variable
echo 'User: $USER, Home: ${HOME}, Path: $PATH' | envsubst '$USER'
# Output: User: john, Home: ${HOME}, Path: $PATH
```

### List Variables

```bash
# List all variables in a string
envsubst --variables 'Config: $CONFIG_FILE, Debug: ${DEBUG_MODE}'
# Output:
# CONFIG_FILE
# DEBUG_MODE
```

## Supported Variable Formats

- `$VARIABLE` - Simple variable reference
- `${VARIABLE}` - Braced variable reference

## Security

This implementation only performs basic variable substitution for security reasons. It does not support:

- Default values: `${VARIABLE-DEFAULT}`
- Command substitution: `$(COMMAND-LIST)` or `` `COMMAND-LIST` ``
- Other shell expansions

## Testing

Run the test suite:

```bash
cargo test
```

## License

MIT License - see LICENSE file for details.
