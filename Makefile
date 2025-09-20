PREFIX      ?= /etc/udev/rules.d
UDEVDIR     ?= $(DESTDIR)/etc/udev/rules.d
UDEVRULE    ?= 99-batify.rules

.PHONY: install check

install: check
	@if [ "$$(id -u)" -ne 0 ]; then echo "Please run as root via sudo"; exit 1; fi
	ID=${SUDO_UID} USER=${SUDO_USER} envsubst < $(UDEVRULE) | tee $(UDEVDIR)/$(UDEVRULE) >/dev/null
	udevadm control --reload-rules

check:
	@command -v envsubst >/dev/null || { \
	  echo "ERROR: envsubst not found. Install the 'gettext' package."; exit 1; }

