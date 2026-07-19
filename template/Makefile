# ROM name is derived from the directory name, e.g. lab1/ -> build/lab1.nes
LAB := $(notdir $(CURDIR))
ROM := build/$(LAB).nes
OBJ := build/main.o

.PHONY: all clean
all: $(ROM)

build:
	mkdir -p build

$(OBJ): src/main.s | build
	ca65 -g src/main.s -o $(OBJ)

$(ROM): $(OBJ) nes.cfg
	ld65 -C nes.cfg $(OBJ) -o $(ROM) \
	--dbgfile build/$(LAB).dbg \
	--mapfile build/$(LAB).map

clean:
	rm -rf build
