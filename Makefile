
PROJECT_NAME := hello
SRCS := hello.asm
OBJS := $(SRCS:.asm=.o)

ASM := nasm
LD := ld

# Default target: builds the executable
all: $(PROJECT_NAME)

# Link object files into the final binary
$(PROJECT_NAME): $(OBJS)
	$(LD) $(OBJS) -o $(PROJECT_NAME)

# Assemble .asm files into .o files
%.o: %.asm
	$(ASM) -f elf64 $< -o $@

# Clean up build artifacts
clean:
	rm -f $(OBJS) $(PROJECT_NAME)

.PHONY: all clean
