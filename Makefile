# no_rf - the bench without RF: the bridge to osmo-bts-trx and the air between the Calypsos.
#   make install [BINDIR=/usr/local/bin]   links no_rf and norf into BINDIR
#   make uninstall
#   make test                              the offline tests (pont/tests_*.py)
PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin

all:
	@echo "nothing to build (Python); make install"

install:
	install -d $(DESTDIR)$(BINDIR)
	ln -sfn $(CURDIR)/no_rf         $(DESTDIR)$(BINDIR)/no_rf
	ln -sfn $(CURDIR)/pont/norf.py  $(DESTDIR)$(BINDIR)/norf

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/no_rf $(DESTDIR)$(BINDIR)/norf

test:
	cd $(CURDIR) && python3 -m pont.tests_air && python3 -m pont.tests_tchh

.PHONY: all install uninstall test

# make deb: the package osmo-banc-no-rf into dist/ (Ubuntu 24.04; needs dpkg-dev and debhelper).
# Built in a copy: nothing is left beside the repository. -d: nothing is compiled, no build-essential needed.
.PHONY: deb
deb:
	@command -v dpkg-buildpackage >/dev/null || { echo "sudo apt install dpkg-dev debhelper"; exit 1; }
	@D="$$(mktemp -d)" && mkdir "$$D/src" \
	  && tar --exclude=./dist --exclude=./.git -cf - . | tar -C "$$D/src" -xf - \
	  && (cd "$$D/src" && dpkg-buildpackage -us -uc -b -d >"$$D/build.log" 2>&1 || { tail -20 "$$D/build.log"; exit 1; }) \
	  && mkdir -p dist && cp "$$D"/osmo-banc-no-rf_*.deb dist/ && rm -r "$$D"
	@ls -1 dist/osmo-banc-no-rf_*.deb
