CC      := cc
CFLAGS  := -std=c11 -Wall -Wextra -g
SRC     := src/main.c
TARGET  := ComputerNetwork

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

run: all
	./$(TARGET)

clean:
	rm -f $(TARGET)
