PYTHON ?= python3
GAVN ?= $(PYTHON) tools/gavn.py
CARD_IMAGE ?= /home/lukeh/toyota-sd-backup/sd-original.img
WORKSPACE ?= workspace
ORIGINAL ?= $(WORKSPACE)/original
STAGE ?= $(WORKSPACE)/build/DATs
OUTPUT_IMAGE ?= $(WORKSPACE)/build/gavn-custom.img
DEVICE ?=
DATS := EB MM RG SS

.PHONY: help extract verify info stage test card verify-image flash restore swf-export clean

help:
	@echo "make extract       extract DATs from CARD_IMAGE into $(ORIGINAL)"
	@echo "make verify        verify all extracted DAT checksums"
	@echo "make info          show DAT header/ROMHDR details"
	@echo "make stage         copy DATs into $(STAGE) for editing"
	@echo "make test          add a harmless test file to staged MM.DAT"
	@echo "make card          build $(OUTPUT_IMAGE) from $(STAGE)"
	@echo "make verify-image  re-extract and verify the generated card image"
	@echo "make flash         write OUTPUT_IMAGE to DEVICE (CONFIRM=YES)"
	@echo "make restore       write CARD_IMAGE to DEVICE (CONFIRM=YES)"
	@echo "make swf-export    fetch JPEXS and export the UI SWF"
	@echo "make clean         remove generated build artifacts"

extract:
	mkdir -p "$(ORIGINAL)"
	$(GAVN) sd-extract "$(CARD_IMAGE)" "$(ORIGINAL)"

verify:
	@for n in $(DATS); do $(GAVN) verify "$(ORIGINAL)/$$n.DAT" || exit 1; done

info:
	@for n in $(DATS); do echo "=== $$n ==="; $(GAVN) info "$(ORIGINAL)/$$n.DAT" || exit 1; done

stage:
	mkdir -p "$(STAGE)"
	@for n in $(DATS); do test -f "$(ORIGINAL)/$$n.DAT" && cp "$(ORIGINAL)/$$n.DAT" "$(STAGE)/$$n.DAT"; done
	@echo "staged DATs in $(STAGE)"

test: stage
	printf 'GAVN custom firmware test\n' > "$(WORKSPACE)/build/hello.txt"
	$(GAVN) add "$(STAGE)/MM.DAT" custom/hello.txt "$(WORKSPACE)/build/hello.txt" -o "$(STAGE)/MM.DAT"
	$(GAVN) verify "$(STAGE)/MM.DAT"

card:
	@test -d "$(STAGE)" || { echo "run 'make stage' or populate $(STAGE) first" >&2; exit 2; }
	scripts/make-card.sh "$(CARD_IMAGE)" "$(STAGE)" "$(OUTPUT_IMAGE)"
	$(MAKE) verify-image

verify-image:
	rm -rf "$(WORKSPACE)/build/verify"
	$(GAVN) sd-extract "$(OUTPUT_IMAGE)" "$(WORKSPACE)/build/verify"
	@for n in $(DATS); do $(GAVN) verify "$(WORKSPACE)/build/verify/$$n.DAT" || exit 1; done

flash:
	@test -n "$(DEVICE)" || { echo "set DEVICE=/dev/sdX" >&2; exit 2; }
	CONFIRM="$${CONFIRM:-}" scripts/flash-card.sh "$(OUTPUT_IMAGE)" "$(DEVICE)"

restore:
	@test -n "$(DEVICE)" || { echo "set DEVICE=/dev/sdX" >&2; exit 2; }
	CONFIRM="$${CONFIRM:-}" scripts/flash-card.sh "$(CARD_IMAGE)" "$(DEVICE)"

swf-export:
	ffdec=$$(scripts/get-ffdec.sh); \
	rm -rf "$(WORKSPACE)/build/swf-src" "$(WORKSPACE)/build/swf"; \
	mkdir -p "$(WORKSPACE)/build/swf-src" "$(WORKSPACE)/build/swf"; \
	$(GAVN) extract "$(ORIGINAL)/MM.DAT" "$(WORKSPACE)/build/swf-src" >/dev/null; \
	"$$ffdec" -export script,text,image,frame "$(WORKSPACE)/build/swf" "$(WORKSPACE)/build/swf-src/Contents_10GAVN.swf"

clean:
	rm -rf "$(WORKSPACE)/build"
