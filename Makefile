LABS := $(wildcard lab*)

.PHONY: all clean
all:
	@for lab in $(LABS); do $(MAKE) -C $$lab || exit 1; done

clean:
	@for lab in $(LABS); do $(MAKE) -C $$lab clean; done

# Create a new lab from the template: make template-lab1
template-%:
	@if [ -e "$*" ]; then echo "error: $* already exists" >&2; exit 1; fi
	cp -r template $*
	@echo "Created $*/ — build it with: make -C $*"
