# makefile for checksum_tool
# Created December 2026 by Oliver Mahmoudi (contact@olivermahmoudi.com)

# Variables
BINARY=checksum_tool
CP=/usr/bin/cp
RM=/usr/bin/rm
INSTALL=/usr/bin/install -m 755
INSTALLPATH=/usr/local/bin
#MANPAGE=checksum_tool.1
#MANPATH=/usr/local/share/man/man1

install: $(BINARY)
	$(INSTALL) $(BINARY) $(INSTALLPATH)
#	$(CP) $(MANPAGE) $(MANPATH)

remove:
	$(RM) -vf $(INSTALLPATH)/$(BINARY)
	$(RM) -vf $(MANPATH)/$(MANPAGE)
