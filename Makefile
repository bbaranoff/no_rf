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
