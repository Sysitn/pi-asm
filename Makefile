.PHONY: all, clean

TARGET := sysitn_asm
BUILD_DIR := build
TYPE ?= LINUX

ifeq ($(TYPE), WINDOWS)
CFLAGS := -f win64
else
CFLAGS := -f elf64
endif

CC := nasm
LD ?= ld

SOURCE := $(wildcard *.asm)

all: $(TARGET)

ifeq ($(TYPE), WINDOWS)
$(TARGET): $(SOURCE) | $(BUILD_DIR)
	$(CC) $(CFLAGS) $^ -o $(BUILD_DIR)/$@.o
	x86_64-w64-mingw32-gcc -nostartfiles -Wl,-e,_start $(BUILD_DIR)/$@.o -o $(BUILD_DIR)/$@.exe -lkernel32
else
$(TARGET): $(SOURCE) | $(BUILD_DIR)
	$(CC) $(CFLAGS) $^ -o $(BUILD_DIR)/$@.o
	$(LD) $(BUILD_DIR)/$@.o -o $(BUILD_DIR)/$@
endif

	
$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)

clean:
	@rm -rf $(BUILD_DIR)