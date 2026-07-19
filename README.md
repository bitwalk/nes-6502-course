# NES 6502 Assembly Course

Learn 6502 assembly by programming the NES from scratch with the [cc65](https://cc65.github.io/) toolchain.

## The book

The full course text lives in [`book/nes-6502-assembly-complete-course.pdf`](book/nes-6502-assembly-complete-course.pdf). Read it alongside the labs — each lab corresponds to a part of the course.

## Labs

Each `labN/` directory is a self-contained cc65 project:

```
lab0/
├── Makefile      # builds build/lab0.nes with ca65 + ld65
├── nes.cfg       # ld65 memory/segment layout (NROM, mapper 0)
└── src/main.s    # the lab's assembly source
```

The labs committed here are my own solutions. If you're following the course as a student, you'll learn far more by writing each lab yourself first and only comparing against mine afterwards.

## Prerequisites

- [cc65](https://cc65.github.io/) (`ca65` assembler + `ld65` linker) — on macOS: `brew install cc65`
- `make`
- An NES emulator to run the ROMs — [Mesen](https://www.mesen.ca/) is recommended for its excellent debugger

## Building

Build a single lab:

```sh
make -C lab0        # or: cd lab0 && make
```

The ROM lands in `lab0/build/lab0.nes` — open it in your emulator. Debug info (`.dbg`, `.map`) is generated next to it.

Build or clean everything from the repo root:

```sh
make          # build all labs
make clean    # remove all build output
```

## Starting a new lab

Create a fresh lab from the template:

```sh
make template-lab1
```

This copies `template/` to `lab1/`. The template contains the standard NES boilerplate (iNES header, reset/init sequence, vblank waits, RAM clear, vectors, blank CHR bank) with `TODO` markers where your lab code goes. The Makefile derives the ROM name from the directory name, so nothing needs editing — just write code in `src/main.s` and `make`.

See [`lab0/`](lab0/) for a complete example of a finished lab — it fills in the template's `TODO`s to set the backdrop color and turn on rendering.
