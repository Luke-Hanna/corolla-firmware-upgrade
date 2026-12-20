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

.PHONY: help ui sim ui-test atlas card verify test test-gavn test-bridge test-ui bridge bridge-car bridge-phone \
        flash-car flash-phone monitor clean

help:
	@echo "head unit:  ui  sim  ui-test  atlas  card  verify"
	@echo "bridge:     bridge  bridge-car  bridge-phone  flash-car  flash-phone  monitor"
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

# card image = stock card + new UI + release stamp + map atlas (if built)
card: ui
	rm -f $(CARD)
	cd headunit && python3 -m gavn build --stock $(STOCK) --release release.json \
	    --ui ../build/ui/soekul.swf $(if $(wildcard build/atlas/MAPS),--maps ../build/atlas/MAPS) --out ../$(CARD)
	cd headunit && python3 -m gavn verify ../$(CARD) --stock $(STOCK) --ui ../build/ui/soekul.swf

verify:
	cd headunit && python3 -m gavn verify ../$(CARD) --stock $(STOCK) --ui ../build/ui/soekul.swf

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

flash-phone: bridge-phone
	$(IDF_ENV) python3 bridge/tools/flash_phone.py $(ESP_BUILD)/phone --port $(PORT) $(if $(FULL),--full)

monitor:
	python3 bridge/tools/monitor.py 60 --port $(PORT)

clean:
	rm -rf build
