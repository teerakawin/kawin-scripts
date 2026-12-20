bin_SCRIPTS = lfs-manual/lfs-manual.sh

man_MANS = lfs-manual/lfs-manual.1

EXTRA_DIST = \
	lfs-manual/lfs-manual.1.adoc

.PHONY: man

man: lfs-manual/lfs-manual.1

lfs-manual/lfs-manual.1: lfs-manual/lfs-manual.1.adoc
	$(A2X) --format=manpage -D lfs-manual $<
