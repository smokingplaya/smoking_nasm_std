# SSSSMOKING nasm STANDART LIBRARY ( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)( ͡° ͜ʖ ͡°)

# ( ͡• _•)

PROJECT_NAME := smokingnasmstd

ifeq ($(OS),Windows_NT)
	PLATFORM := windows
	FORMAT := win64
	FILE_EXT := .dll
else
	$(error unknown platform: $(UNAME))
endif

ASM := nasm
LD := ld

SRC := ./src
TARGET_DIR := ./target/$(FORMAT)
TARGET := $(TARGET_DIR)/$(PROJECT_NAME)$(FILE_EXT)

OBJECTS := \
	$(TARGET_DIR)/string.o \
	$(TARGET_DIR)/print.o \
	$(TARGET_DIR)/panic.o

all: $(TARGET)

$(TARGET_DIR):
	mkdir -p $@

$(TARGET_DIR)/string.o: $(SRC)/string.asm | $(TARGET_DIR)
	$(ASM) -f $(FORMAT) $< -o $@

$(TARGET_DIR)/print.o: $(SRC)/platform/$(FORMAT)/print.asm | $(TARGET_DIR)
	$(ASM) -f $(FORMAT) $< -o $@

$(TARGET_DIR)/panic.o: $(SRC)/platform/$(FORMAT)/panic.asm | $(TARGET_DIR)
	$(ASM) -f $(FORMAT) $< -o $@

$(TARGET): $(OBJECTS)
	$(LD) -o $@ $^ -lkernel32 -lntdll

clean:
	rm -rf ./target

.PHONY: all clean