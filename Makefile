CC	:= gcc
CFLAGS	:= -std=c89 -Wall -Wextra
CDFLAGS	:= -g -DISDEBUG

TARGET	:= evl
SRCS	:= $(wildcard *.c)

.PHONY: all
all: $(TARGET)

.PHONY: debug
debug: CFLAGS += $(CDFLAGS)
debug: all

.PHONY: clean
clean:
	rm -rf $(TARGET)

$(TARGET):
	$(CC) $(CFLAGS) $(SRCS) -o $@

