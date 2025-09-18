# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial implementation of envsubst in Rust
- Support for `$VARIABLE` and `${VARIABLE}` syntax
- Variables mode (`-v/--variables`) to list variables
- Selective substitution based on shell format
- Cross-platform binary builds via GitHub Actions
- Comprehensive test suite
- Documentation and examples

### Security
- Only supports basic variable substitution (no shell expansions for security)

## [1.0.0] - $(date +%Y-%m-%d)

### Added
- Initial release of renvsubst
- Full compatibility with GNU envsubst
- Cross-platform support (Linux, macOS, Windows)
- Multiple architectures (x86_64, ARM64)
