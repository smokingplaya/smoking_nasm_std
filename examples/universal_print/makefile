PROJECT_NAME := universal_print

UNAME := $(shell uname -s)

ifeq ($(OS),Windows_NT)
	PLATFORM := windows
	FORMAT := win64
	FILE_EXT := .exe
else
	$(error unknown platform: $(UNAME))
endif

ASM := nasm
LD := ld

OBJECTS := ./$(PROJECT_NAME).o ./print.o ./string.o ./panic.o

all: ./$(PROJECT_NAME)$(FILE_EXT)

./$(PROJECT_NAME).o: ./$(PROJECT_NAME).asm
	$(ASM) -f $(FORMAT) $< -o $@

./print.o: ./../../src/platform/$(FORMAT)/print.asm
	$(ASM) -f $(FORMAT) $< -o $@

./string.o: ./../../src/string.asm
	$(ASM) -f $(FORMAT) $< -o $@

./panic.o: ./../../src/platform/$(FORMAT)/panic.asm
	$(ASM) -f $(FORMAT) $< -o $@

./$(PROJECT_NAME)$(FILE_EXT): $(OBJECTS)
	$(LD) -e _start --subsystem console -o $@ $^ -lkernel32 -lntdll

clean:
	rm -f $(OBJECTS) ./$(PROJECT_NAME)$(FILE_EXT)

.PHONY: all clean