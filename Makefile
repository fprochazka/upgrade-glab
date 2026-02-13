PREFIX ?= $(HOME)/.local

install:
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 755 upgrade-glab $(DESTDIR)$(PREFIX)/bin/upgrade-glab

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/upgrade-glab

.PHONY: install uninstall
