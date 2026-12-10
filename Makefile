.PHONY: all, clean

TARGET := sysitn_asm
BUILD_DIR := build
CFLAGS := -f elf64
CC := nasm
LD ?= ld

SOURCE := $(wildcard *.asm)

all: $(TARGET)

$(TARGET): $(SOURCE) | $(BUILD_DIR)
	$(CC) $(CFLAGS) $^ -o $(BUILD_DIR)/$@.o
	$(LD) $(BUILD_DIR)/$@.o -o $(BUILD_DIR)/$@

$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)

clean:
	@rm -rf $(BUILD_DIR)