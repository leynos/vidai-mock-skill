SKILL_DIR := vidai-mock
DIST_DIR := dist
SKILL_PACKAGE := $(DIST_DIR)/vidai-mock.skill

.PHONY: package-skill

package-skill:
	mkdir -p $(DIST_DIR)
	rm -f $(SKILL_PACKAGE)
	cd $(SKILL_DIR) && entries=$$(find . -mindepth 1 -maxdepth 1 \( -name 'SKILL.md' -o -type d \) -printf '%P\n' | LC_ALL=C sort); \
		test -n "$$entries"; \
		zip -q -r "../$(SKILL_PACKAGE)" $$entries
