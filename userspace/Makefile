# UnixOS Userspace Makefile

CC ?= clang
SYSROOT ?= ../sysroot
CFLAGS = -target aarch64-unknown-none-elf \
         -ffreestanding -fno-builtin \
         -nostdlib -nostdinc \
         -fPIE \
         -I$(SYSROOT)/include \
         -O2 -Wall -Wextra

LD ?= ld.lld
LDFLAGS = -static -pie

BUILD_DIR = ../build/userspace
LIBC_DIR = $(SYSROOT)/lib

# CRT and libc for linking
CRT0 = $(LIBC_DIR)/crt1.o
LIBC = $(LIBC_DIR)/libc.a
LIBGCC = /opt/homebrew/Cellar/aarch64-elf-gcc/15.2.0/lib/gcc/aarch64-elf/15.2.0/libgcc.a

.PHONY: all clean init shell coreutils dirs

all: dirs init shell login coreutils

# Ensure build directories exist
dirs:
	@mkdir -p $(BUILD_DIR)/bin
	@mkdir -p $(BUILD_DIR)/sbin

# Init program
init: dirs
	@echo "[BUILD] init"
	@$(CC) $(CFLAGS) -c init/init.c -o $(BUILD_DIR)/init.o
	@$(LD) $(LDFLAGS) -o $(BUILD_DIR)/sbin/init $(CRT0) $(BUILD_DIR)/init.o $(LIBC) $(LIBGCC)

# Shell
shell: dirs
	@echo "[BUILD] shell"
	@$(CC) $(CFLAGS) -c shell/shell.c -o $(BUILD_DIR)/shell.o
	@$(LD) $(LDFLAGS) -o $(BUILD_DIR)/bin/sh $(BUILD_DIR)/shell.o $(LIBC) $(LIBGCC)

# Coreutils
coreutils: dirs
	@echo "[BUILD] coreutils (placeholder)"
	# Will be built when implemented

# Login
login: dirs
	@echo "[BUILD] login"
	@mkdir -p $(BUILD_DIR)/bin
	@$(CC) $(CFLAGS) -c login/login.c -o $(BUILD_DIR)/login.o
	@$(LD) $(LDFLAGS) -o $(BUILD_DIR)/bin/login $(CRT0) $(BUILD_DIR)/login.o $(LIBC) $(LIBGCC)

clean:
	rm -rf $(BUILD_DIR)
