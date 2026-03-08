# Variables
EXT_NAME = libreoffice-rehearsal-timer
# This pulls the version string directly from your description.xml
VERSION = $(shell grep -oP '(?<=<version value=")[^"]*' description.xml)
TARGET = ../$(EXT_NAME)_v$(VERSION).oxt

.PHONY: all build clean install

all: build

build:
	@echo "Packaging version $(VERSION) to $(TARGET)..."
	# -FS (File Sync) updates the zip only with changed files
	zip -rFS $(TARGET) . -x ".*" -x "__MACOSX" -x "Makefile" -x "*.oxt"

install: build
	@echo "Installing $(TARGET) to LibreOffice..."
	unopkg add -f $(TARGET)

clean:
	@echo "Removing local builds..."
	rm -f ../$(EXT_NAME)*.oxt
