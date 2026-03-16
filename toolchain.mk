# Auto-generated toolchain configuration
# Source this file or include in Makefile

# LLVM paths (Homebrew on Apple Silicon)
LLVM_PATH := /opt/homebrew/opt/llvm

# Toolchain binaries
export CC := $(LLVM_PATH)/bin/clang
export CXX := $(LLVM_PATH)/bin/clang++
export LD := $(LLVM_PATH)/bin/ld.lld
export AR := $(LLVM_PATH)/bin/llvm-ar
export AS := $(LLVM_PATH)/bin/clang
export OBJCOPY := $(LLVM_PATH)/bin/llvm-objcopy
export OBJDUMP := $(LLVM_PATH)/bin/llvm-objdump
export STRIP := $(LLVM_PATH)/bin/llvm-strip
export NM := $(LLVM_PATH)/bin/llvm-nm
export RANLIB := $(LLVM_PATH)/bin/llvm-ranlib

# Add to PATH
export PATH := $(LLVM_PATH)/bin:$(PATH)
