# NES 6502 Assembly Course

Learn 6502 assembly by programming the NES from scratch with the [cc65](https://cc65.github.io/) toolchain.

## The book

The full course text lives in [`book/nes-6502-assembly-complete-course.pdf`](book/nes-6502-assembly-complete-course.pdf). Read it alongside the labs — each lab corresponds to a part of the course.

## Labs

You create each lab yourself from the template (see [Starting a new lab](#starting-a-new-lab)). Labs live outside the course repo, in a sibling `nes-6502-course-labs/` directory — make that your own git repo. Every lab is a self-contained cc65 project:

```
lab0/
├── Makefile      # builds build/lab0.nes with ca65 + ld65
├── nes.cfg       # ld65 memory/segment layout (NROM, mapper 0)
└── src/main.s    # the lab's assembly source
```

My own labs live in [nes-6502-course-labs](https://github.com/bitwalk/nes-6502-course-labs) — you'll learn far more by writing each lab yourself before comparing.

## Prerequisites

- [cc65](https://cc65.github.io/) (`ca65` assembler + `ld65` linker) — on macOS: `brew install cc65`
- `make`
- An NES emulator to run the ROMs — [Mesen](https://www.mesen.ca/) is recommended for its excellent debugger

## Building

Build a lab from inside its directory:

```sh
cd ../nes-6502-course-labs/lab0 && make
```

The ROM lands in `build/lab0.nes` — open it in your emulator. Debug info (`.dbg`, `.map`) is generated next to it.

## Starting a new lab

From the course repo, create a fresh lab from the template:

```sh
make template-lab0
```

This copies `template/` to `../nes-6502-course-labs/lab0/` (set `LABS_DIR=path` to put labs elsewhere). The template contains the standard NES boilerplate (iNES header, reset/init sequence, vblank waits, RAM clear, vectors, blank CHR bank) with `TODO` markers where your lab code goes. The Makefile derives the ROM name from the directory name, so nothing needs editing — just write code in `src/main.s` and `make`.
