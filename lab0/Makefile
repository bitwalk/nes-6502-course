ROM := build/lab0.nes
OBJ := build/main.o

.PHONY: all clean
all: $(ROM)

build:
	mkdir -p build

$(OBJ): src/main.s | build
	ca65 -g src/main.s -o $(OBJ)

$(ROM): $(OBJ) nes.cfg
	ld65 -C nes.cfg $(OBJ) -o $(ROM) \
	--dbgfile build/lab0.dbg \
	--mapfile build/lab0.map

clean:
	rm -rf build