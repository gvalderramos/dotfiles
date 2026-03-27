DOTFILES := $(CURDIR)
HOME_DIR := $(HOME)

.PHONY: install uninstall help

install:
	@echo "Creating symlinks from $(DOTFILES) to $(HOME_DIR)"
	@set -e; \
	install_link() { \
	  src="$$1"; dst="$$2"; \
	  mkdir -p "$$(dirname "$$dst")"; \
	  if [ -L "$$dst" ] || [ -e "$$dst" ]; then rm -rf "$$dst"; fi; \
	  ln -s "$$src" "$$dst"; \
	  echo "$$dst -> $$src"; \
	}; \
	install_link "$(DOTFILES)/vim" "$(HOME_DIR)/.vim"; \
	install_link "$(DOTFILES)/vim/vimrc" "$(HOME_DIR)/.vimrc"; \
	install_link "$(DOTFILES)/local/bin" "$(HOME_DIR)/.local/bin"; \
	install_link "$(DOTFILES)/local/share/fonts" "$(HOME_DIR)/.local/share/fonts"; \
	install_link "$(DOTFILES)/config/coc" "$(HOME_DIR)/.config/coc"; \
	install_link "$(DOTFILES)/config/kitty" "$(HOME_DIR)/.config/kitty"; \
	echo "Symlinks created."

uninstall:
	@echo "Removing symlinks"
	@set -e; \
	rm -rf "$(HOME_DIR)/.vim"; \
	rm -rf "$(HOME_DIR)/.vimrc"; \
	rm -rf "$(HOME_DIR)/.local/bin"; \
	rm -rf "$(HOME_DIR)/.local/share/fonts"; \
	rm -rf "$(HOME_DIR)/.config/coc"; \
	rm -rf "$(HOME_DIR)/.config/kitty"; \
	echo "Removed."

help:
	@echo "Usage:"; \
	echo "  make install   # create symlinks"; \
	echo "  make uninstall # remove symlinks"
