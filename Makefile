# Atualiza os lockfiles de todas as pastas do repositório.
#   make          atualiza os pnpm-lock.yaml (sem node_modules)
#   make install  o mesmo, e instala as dependências com pnpm
#   make check    confere se os lockfiles estão em dia
#   make outdated lista as dependências desatualizadas
#   make upgrade  aplica as versões novas nos package.json
#   make upgrade NCU_FLAGS="--target minor"

find_dirs = $(shell find . -name node_modules -prune -o -name $(1) -exec dirname {} \; | sort)
PNPM_DIRS := $(sort . $(call find_dirs,pnpm-lock.yaml))

.PHONY: lock lock-pnpm install check

lock: lock-pnpm

lock-pnpm:
	@set -e; for d in $(PNPM_DIRS); do \
		echo "==> pnpm: $$d"; \
		(cd "$$d" && pnpm install --lockfile-only --no-frozen-lockfile); \
	done


install: lock
	pnpm install --frozen-lockfile

check:
	@set -e; for d in $(PNPM_DIRS); do \
		echo "==> pnpm: $$d"; \
		(cd "$$d" && pnpm install --frozen-lockfile --lockfile-only); \
	done

# Todas as pastas com package.json, fora dependências e saídas de build.
PKG_DIRS := $(sort $(shell find . \( -name node_modules -o -name dist -o -name .next -o -name .astro -o -name .output \) -prune -o -name package.json -exec dirname {} \;))
NCU_FLAGS ?= --reject named-routes-mcp-typescript

# $(call ncu,<opções>) roda o npm-check-updates em cada pasta.
define ncu
	@set -e; for d in $(PKG_DIRS); do \
		echo "==> ncu: $$d"; \
		(cd "$$d" && npx --yes npm-check-updates $(1) $(NCU_FLAGS)); \
	done
endef

.PHONY: outdated upgrade

outdated:
	$(call ncu)

upgrade:
	$(call ncu,-u)
	@$(MAKE) lock