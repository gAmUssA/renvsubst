# 🔧 Windsurf Makefile for renvsubst - Rust envsubst implementation
# Based on Davis-Hansson Best Practices

# Makefile Preamble
SHELL := bash
.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -c
.DELETE_ON_ERROR:
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules
.RECIPEPREFIX = >

# GNU Make 4.0+ version check
ifeq ($(origin .RECIPEPREFIX), undefined)
$(error This Make does not support .RECIPEPREFIX. Please use GNU Make 4.0 or later)
endif

# Colors for output
RED := \033[31m
GREEN := \033[32m
YELLOW := \033[33m
BLUE := \033[34m
RESET := \033[0m


# Default target
.DEFAULT_GOAL := help

# Project variables
PROJECT_NAME := renvsubst
BINARY_NAME := envsubst
TARGET_DIR := target
RELEASE_DIR := $(TARGET_DIR)/release
DEBUG_DIR := $(TARGET_DIR)/debug

# Phony targets
.PHONY: help build test clean install uninstall check fmt clippy doc run status

## 📋 Show available targets
help:
> @echo "🦀 $(PROJECT_NAME) - Rust envsubst implementation"
> @echo ""
> @echo "$(BLUE)Available targets:$(RESET)"
> @echo "  $(GREEN)build$(RESET)     - 🔨 Build the project in release mode"
> @echo "  $(GREEN)debug$(RESET)     - 🐛 Build the project in debug mode"
> @echo "  $(GREEN)test$(RESET)      - 🧪 Run all tests"
> @echo "  $(GREEN)check$(RESET)     - ✅ Check code without building"
> @echo "  $(GREEN)fmt$(RESET)       - 🎨 Format code with rustfmt"
> @echo "  $(GREEN)clippy$(RESET)    - 📎 Run clippy linter"
> @echo "  $(GREEN)doc$(RESET)       - 📚 Generate documentation"
> @echo "  $(GREEN)run$(RESET)       - 🚀 Run the debug binary"
> @echo "  $(GREEN)install$(RESET)   - 📦 Install binary to ~/.cargo/bin"
> @echo "  $(GREEN)uninstall$(RESET) - 🗑️  Uninstall binary"
> @echo "  $(GREEN)clean$(RESET)     - 🧹 Clean build artifacts"
> @echo "  $(GREEN)status$(RESET)    - 📊 Show build status"
> @echo ""

## 🔨 Build the project in release mode
build: $(RELEASE_DIR)/$(BINARY_NAME)

$(RELEASE_DIR)/$(BINARY_NAME): Cargo.toml src/main.rs
> @echo "$(BLUE)🔨 Building $(PROJECT_NAME) in release mode...$(RESET)"
> cargo build --release
> @echo "$(GREEN)✅ Build complete: $@$(RESET)"

## 🐛 Build the project in debug mode
debug: $(DEBUG_DIR)/$(BINARY_NAME)

$(DEBUG_DIR)/$(BINARY_NAME): Cargo.toml src/main.rs
> @echo "$(BLUE)🐛 Building $(PROJECT_NAME) in debug mode...$(RESET)"
> cargo build
> @echo "$(GREEN)✅ Debug build complete: $@$(RESET)"

## 🧪 Run all tests
test:
> @echo "$(BLUE)🧪 Running tests...$(RESET)"
> cargo test
> @echo "$(GREEN)✅ All tests passed$(RESET)"

## ✅ Check code without building
check:
> @echo "$(BLUE)✅ Checking code...$(RESET)"
> cargo check
> @echo "$(GREEN)✅ Code check complete$(RESET)"

## 🎨 Format code with rustfmt
fmt:
> @echo "$(BLUE)🎨 Formatting code...$(RESET)"
> cargo fmt
> @echo "$(GREEN)✅ Code formatted$(RESET)"

## 📎 Run clippy linter
clippy:
> @echo "$(BLUE)📎 Running clippy...$(RESET)"
> cargo clippy -- -D warnings
> @echo "$(GREEN)✅ Clippy checks passed$(RESET)"

## 📚 Generate documentation
doc:
> @echo "$(BLUE)📚 Generating documentation...$(RESET)"
> cargo doc --no-deps --open
> @echo "$(GREEN)✅ Documentation generated$(RESET)"

## 🚀 Run the debug binary
run: debug
> @echo "$(BLUE)🚀 Running $(BINARY_NAME)...$(RESET)"
> ./$(DEBUG_DIR)/$(BINARY_NAME) --help

## 📦 Install binary to ~/.cargo/bin
install:
> @echo "$(BLUE)📦 Installing $(BINARY_NAME)...$(RESET)"
> cargo install --path .
> @echo "$(GREEN)✅ $(BINARY_NAME) installed to ~/.cargo/bin$(RESET)"

## 🗑️ Uninstall binary
uninstall:
> @echo "$(BLUE)🗑️  Uninstalling $(BINARY_NAME)...$(RESET)"
> cargo uninstall $(PROJECT_NAME)
> @echo "$(GREEN)✅ $(BINARY_NAME) uninstalled$(RESET)"

## 🧹 Clean build artifacts
clean:
> @echo "$(BLUE)🧹 Cleaning build artifacts...$(RESET)"
> cargo clean
> @echo "$(GREEN)✅ Clean complete$(RESET)"

## 📊 Show build status
status:
> @echo "$(BLUE)📊 Build Status:$(RESET)"
> @if [ -f "$(RELEASE_DIR)/$(BINARY_NAME)" ]; then
>   echo "$(GREEN)✅ Release binary: $(RELEASE_DIR)/$(BINARY_NAME)$(RESET)"
> else
>   echo "$(YELLOW)⚠️  Release binary not built$(RESET)"
> fi
> @if [ -f "$(DEBUG_DIR)/$(BINARY_NAME)" ]; then
>   echo "$(GREEN)✅ Debug binary: $(DEBUG_DIR)/$(BINARY_NAME)$(RESET)"
> else
>   echo "$(YELLOW)⚠️  Debug binary not built$(RESET)"
> fi
> @echo "$(BLUE)📁 Project structure:$(RESET)"
> @find . -name "*.rs" -o -name "Cargo.toml" -o -name "Makefile" | head -10
