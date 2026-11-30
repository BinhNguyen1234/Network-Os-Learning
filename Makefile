CC       := cc
CFLAGS   := -std=c11 -Wall -Wextra -g -Iinclude -Ithird_party
BUILDDIR := build/make
TARGET   := $(BUILDDIR)/ComputerNetwork

SRC := src/main.c src/greet.c
OBJ := $(patsubst src/%.c,$(BUILDDIR)/%.o,$(SRC))

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) -o $(TARGET) $(OBJ)

$(BUILDDIR)/main.o: src/main.c include/greet.h third_party/mini_log.h | $(BUILDDIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILDDIR)/greet.o: src/greet.c include/greet.h | $(BUILDDIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILDDIR):
	mkdir -p $(BUILDDIR)

run: all
	./$(TARGET)

clean:
	rm -rf $(BUILDDIR)
