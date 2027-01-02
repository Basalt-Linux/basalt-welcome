# Basalt Welcome build and install rules.
PREFIX ?= /usr
DESTDIR ?=

all:
	python3 -m py_compile basalt-welcome

install:
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 0755 basalt-welcome $(DESTDIR)$(PREFIX)/bin/
	install -d $(DESTDIR)$(PREFIX)/share/applications
	install -m 0644 data/basalt-welcome.desktop $(DESTDIR)$(PREFIX)/share/applications/
	install -d $(DESTDIR)/etc/xdg/autostart
	install -m 0644 data/basalt-welcome-autostart.desktop $(DESTDIR)/etc/xdg/autostart/
	for size in 16 22 24 32 48 64 128 256; do \
		install -d $(DESTDIR)$(PREFIX)/share/icons/hicolor/$${size}x$${size}/apps; \
		install -m 0644 data/icons/hicolor/$${size}x$${size}/apps/basalt-welcome.png $(DESTDIR)$(PREFIX)/share/icons/hicolor/$${size}x$${size}/apps/; \
	done
	install -d $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps
	install -m 0644 data/icons/hicolor/scalable/apps/basalt-welcome.svg $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/

clean:
	rm -rf __pycache__ debs

.PHONY: all install clean
