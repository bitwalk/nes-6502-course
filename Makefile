# Labs are created outside the course repo, in a sibling directory.
LABS_DIR ?= ../nes-6502-course-labs

# Create a new lab from the template: make template-lab0
template-%:
	@if [ -e "$(LABS_DIR)/$*" ]; then echo "error: $(LABS_DIR)/$* already exists" >&2; exit 1; fi
	@mkdir -p $(LABS_DIR)
	cp -r template $(LABS_DIR)/$*
	@echo "Created $(LABS_DIR)/$*/ — build it with: make -C $(LABS_DIR)/$*"
