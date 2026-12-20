# SOEKUL: everything builds from here. `make help` lists the targets.
#
# Paths you may need to set:
#   STOCK   image of the stock update card (the only firmware input; never modified)
#   IDF     ESP-IDF v6.1.1 checkout with bridge/patches applied
#   FFDEC   ffdec.jar (or run tools/get-ffdec.sh)

# Put machine-specific values in local.mk (not committed), e.g.
#   STOCK = /backups/sd-original.img
-include local.mk

STOCK      ?= sd-original.img
IDF        ?= $(IDF_PATH)
IDF_TOOLS  ?= $(HOME)/.espressif
ESP_BUILD  ?= build/esp
PORT       ?= /dev/ttyUSB0
TILES      ?= $(HOME)/.cache/soekul-tiles

IDF_ENV = export IDF_TOOLS_PATH=$(IDF_TOOLS); . $(IDF)/export.sh >/dev/null;
RELEASE = $(shell python3 -c "import json;print(json.load(open('headunit/release.json'))['header'])")
CARD    = build/card-$(RELEASE).img
SD_BACKUP ?= build/sd-backup
OSM_PY   ?= python3
OSM_BBOX ?= -39.25,140.90,-33.95,150.05

.PHONY: help roads route flash-route ui sim ui-test atlas card verify sd test test-gavn test-bridge test-ui bridge bridge-car bridge-phone \
        flash-car flash-phone monitor clean

help:
	@echo "head unit:  roads  ui  sim  ui-test  card  verify  sd DEV=/dev/sdX"
	@echo "bridge:     bridge  bridge-car  bridge-phone  flash-car  flash-phone  monitor  route  flash-route"
	@echo "checks:     test (= test-gavn test-bridge test-ui)"
	@echo "card image: $(CARD) from STOCK=$(STOCK)"

# ---- head unit -------------------------------------------------------------------
ui:
	python3 headunit/ui/build.py

sim:
	python3 headunit/ui/build.py --sim
	@echo "run: ruffle build/ui/soekul-sim.swf   (keys are listed in headunit/ui/sim/native.as)"

atlas:
	python3 headunit/maps/build_atlas.py --out build/atlas --cache $(TILES)

# NAV road map + place search from an OpenStreetMap extract (needs pyosmium: OSM_PY is a
# python that has it). Victoria: download.openstreetmap.fr/extracts/oceania/australia/
roads:
	@test -n "$(OSM_PBF)" || { echo "set OSM_PBF (e.g. in local.mk) to a .osm.pbf extract"; exit 2; }
	$(OSM_PY) -I headunit/maps/roads.py $(OSM_PBF) --bbox=$(OSM_BBOX) -o build/maps/roads.as

# turn-by-turn graph for the bridge's "route" partition; places in the UI's order (make roads first)
route:
	@test -n "$(OSM_PBF)" || { echo "set OSM_PBF (e.g. in local.mk) to a .osm.pbf extract"; exit 2; }
	@test -f build/maps/places.txt || { echo "run make roads first (the place list)"; exit 2; }
	mkdir -p build/route
	$(OSM_PY) -I bridge/route/ch.py $(OSM_PBF) --places build/maps/places.txt -o build/route/route.bin \
	    --cases build/route/cases.txt

# card image = stock card + new UI + release stamp + map atlas (if built)
card: ui
	rm -f $(CARD)
	cd headunit && python3 -m gavn build --stock $(STOCK) --release release.json \
	    --ui ../build/ui/soekul.swf $(if $(wildcard build/atlas/MAPS),--maps ../build/atlas/MAPS) --out ../$(CARD)
	cd headunit && python3 -m gavn verify ../$(CARD) --stock $(STOCK) --ui ../build/ui/soekul.swf

verify:
	cd headunit && python3 -m gavn verify ../$(CARD) --stock $(STOCK) --ui ../build/ui/soekul.swf

# update a card already holding the image named in build/sd-last: writes only the
# changed 4 MiB chunks (about a minute instead of ~25), backup of them in SD_BACKUP
sd:
	@test -n "$(DEV)" || { echo "usage: make sd DEV=/dev/sdX  (lsblk: the 3.7 GB card)"; exit 2; }
	@test -f build/sd-last || { echo "build/sd-last missing: write the card in full once (building.md)"; exit 2; }
	mkdir -p $(SD_BACKUP)
	sudo python3 tools/sdwrite.py --device $(DEV) --last $$(cat build/sd-last) --image $(CARD) \
	    --backup $(SD_BACKUP)/sd-before-$(RELEASE).chunks
	echo $(CARD) > build/sd-last

# ---- checks --------------------------------------------------------------------------
test: test-gavn test-bridge test-ui

test-gavn:
	cd headunit && python3 -m unittest discover -s tests

# the bridge's portable parts, compiled for this machine
test-bridge:
	mkdir -p build
	cc -Wall -Wextra -Werror -Ibridge/common/include bridge/common/link.c bridge/common/test/test_link.c -o build/test_link
	./build/test_link
	cc -Wall -Wextra -Werror -Ibridge/common/include -Ibridge/car/test/stub -Ibridge/car/main \
	    bridge/car/main/navdata.c bridge/common/link.c bridge/car/test/test_navdata.c -o build/test_navdata
	./build/test_navdata
	cc -Wall -Wextra -Werror bridge/route/keycode.c bridge/route/test_keycode.c -o build/test_keycode
	./build/test_keycode
	@if [ -f build/route/route.bin ]; then \
	    cc -O2 -Wall -Wextra -Werror bridge/route/route.c bridge/route/test_route.c -o build/test_route -lm && \
	    ./build/test_route build/route/route.bin build/route/cases.txt && \
	    cc -O2 -Wall -Wextra -Werror bridge/route/route.c bridge/route/guide.c bridge/route/test_guide.c -o build/test_guide -lm && \
	    ./build/test_guide build/route/route.bin 1 >/dev/null && echo "guidance drive passed"; \
	else echo "(no build/route/route.bin: router tests skipped; make route)"; fi

test-ui:
	headunit/ui/tests/run.sh

# ---- bridge --------------------------------------------------------------------------
bridge: bridge-car bridge-phone

bridge-car:
	$(IDF_ENV) cd bridge/car && idf.py -B $(abspath $(ESP_BUILD))/car build

bridge-phone:
	$(IDF_ENV) cd bridge/phone && idf.py -B $(abspath $(ESP_BUILD))/phone build

# The car side is on USB. First flash after the old Arduino firmware: add FULL=1
# to the phone flash as well (bootloader + partition table + otadata).
flash-car: bridge-car
	$(IDF_ENV) cd bridge/car && idf.py -B $(abspath $(ESP_BUILD))/car -p $(PORT) flash

# the road graph only (the app keeps running from its own partition)
flash-route:
	@test -f build/route/route.bin || { echo "make route first"; exit 2; }
	$(IDF_ENV) esptool.py -p $(PORT) write_flash 0xD0000 build/route/route.bin

flash-phone: bridge-phone
	$(IDF_ENV) python3 bridge/tools/flash_phone.py $(ESP_BUILD)/phone --port $(PORT) $(if $(FULL),--full)

monitor:
	python3 bridge/tools/monitor.py 60 --port $(PORT)

clean:
	rm -rf build
