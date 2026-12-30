PREFIX ?= /usr
IGNORE ?=
THEMES ?= color-schemes konsole plasma wallpapers

# excludes IGNORE from THEMES list
THEMES := $(filter-out $(IGNORE), $(THEMES))

all:

install:
	mkdir -p $(DESTDIR)$(PREFIX)/share
	cp -R $(THEMES) $(DESTDIR)$(PREFIX)/share

uninstall:
	-rm -f $(DESTDIR)$(PREFIX)/share/color-schemes/CatppuccinMocha.colors
	-rm -f $(DESTDIR)$(PREFIX)/share/konsole/CatppuccinMocha.colorscheme
	-rm -f $(DESTDIR)$(PREFIX)/share/konsole/CatppuccinMocha.profile
	-rm -rf $(DESTDIR)$(PREFIX)/share/plasma/look-and-feel/org.yavalinux.catppuccinmocha
	-rm -rf $(DESTDIR)$(PREFIX)/share/wallpapers/Ainyava

_get_version:
	$(eval VERSION := $(shell git show -s --format=%cd --date=format:%Y%m%d HEAD))
	@echo $(VERSION)

dist: _get_version
	git archive --format=tar.gz -o $(notdir $(CURDIR))-$(VERSION).tar.gz master -- $(THEMES)

release: _get_version
	git tag -f $(VERSION)
	git push origin
	git push origin --tags

undo_release: _get_version
	-git tag -d $(VERSION)
	-git push --delete origin $(VERSION)


.PHONY: all install uninstall _get_version dist release undo_release

# .BEGIN is ignored by GNU make so we can use it as a guard
.BEGIN:
	@head -3 Makefile
	@false
