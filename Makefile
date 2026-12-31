HUGO ?= hugo
BASEURL ?= https://wilsonify.github.io/hugo-universal-theme/
SITE_DIR := exampleSite
PUBLIC_DIR := $(SITE_DIR)/public

.PHONY: all build check clean serve help

all: build

build: clean
	cd $(SITE_DIR) && $(HUGO) --minify --baseURL "$(BASEURL)"

check: build
	@test -s $(PUBLIC_DIR)/index.html || (echo "Missing built site index"; exit 1)
	@test -s $(PUBLIC_DIR)/sitemap.xml || (echo "Missing built sitemap"; exit 1)
	@echo "Hugo theme demo check passed."

serve:
	cd $(SITE_DIR) && $(HUGO) server --baseURL "$(BASEURL)"

clean:
	rm -rf $(PUBLIC_DIR) $(SITE_DIR)/resources/_gen resources/_gen public

help:
	@echo "make all / make build  - build the example site into $(PUBLIC_DIR)"
	@echo "make check             - build and check required output files"
	@echo "make serve             - run the local Hugo server"
	@echo "make clean             - remove generated output"
