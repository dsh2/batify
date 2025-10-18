PREFIX      ?= /etc/udev/rules.d
UDEVDIR     ?= $(DESTDIR)/etc/udev/rules.d
UDEVRULE    ?= 99-batify.rules

.PHONY: install check

install: 
	@if [ "$$(id -u)" -ne 0 ]; then echo "Please run as root via sudo"; exit 1; fi
	sed -e "s.@ID@.${SUDO_UID}." -e "s.@USER@.${SUDO_USER}." < $(UDEVRULE) > $(UDEVDIR)/$(UDEVRULE)
	udevadm control --reload-rules
