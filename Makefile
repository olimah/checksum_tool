# makefile for checksum_tool
# Created December 2026 by Oliver Mahmoudi (contact@olivermahmoudi.com)

# Variables
BINARY=checksum_tool
CP=/usr/bin/cp
GZIP=/usr/bin/gzip -k
INSTALL=/usr/bin/install -m 755
INSTALLPATH=/usr/local/bin
RM=/usr/bin/rm -vf
MANPAGE=checksum_tool.1
MANPAGE_GZ=checksum_tool.1.gz
MANPATH=/usr/local/share/man/man1

install: $(BINARY)
	$(INSTALL) $(BINARY) $(INSTALLPATH)
	$(GZIP) $(MANPAGE)
	$(CP) $(MANPAGE_GZ) $(MANPATH)

deinstall:
	$(RM) $(INSTALLPATH)/$(BINARY)
	$(RM) $(MANPATH)/$(MANPAGE_GZ)

.PHONY: clean
clean:
	$(RM) $(MANPAGE_GZ)
