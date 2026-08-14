# Naadi — single-repo git promotion targets
# Flow: feature/* → develop → beta → stable
.DEFAULT_GOAL := help

BRANCH := $(shell git rev-parse --abbrev-ref HEAD)
MSG    ?= chore: update naadi

.PHONY: help status push-current merge-to-develop merge-to-beta merge-to-stable

help: ## Show available targets
	@echo ""
	@echo "\033[1;33mNaadi git promotions (develop → beta → stable):\033[0m"
	@echo "  \033[36mmake status\033[0m            Git status"
	@echo "  \033[36mmake push-current\033[0m      Commit all changes & push current branch (MSG=\"...\" to override message)"
	@echo "  \033[36mmake merge-to-develop\033[0m  Merge current branch → develop, push"
	@echo "  \033[36mmake merge-to-beta\033[0m     Merge develop → beta, push (creates beta on first use)"
	@echo "  \033[36mmake merge-to-stable\033[0m   Merge beta → stable, push"
	@echo ""

status: ## Git status
	@git status --short --branch

push-current: ## Commit all changes & push current branch
	@git add -A
	@git diff --cached --quiet || git commit -m "$(MSG)"
	@git push origin HEAD
	@echo "✓ pushed $(BRANCH)"

merge-to-develop: ## Merge current branch → develop, push
	@test "$(BRANCH)" != "develop" || { echo "already on develop — nothing to merge"; exit 1; }
	@git diff --quiet && git diff --cached --quiet || { echo "✗ uncommitted changes — run 'make push-current' first"; exit 1; }
	@git fetch origin
	@git checkout develop && git pull --rebase origin develop
	@git merge --no-ff $(BRANCH) -m "merge: $(BRANCH) → develop"
	@git push origin develop
	@git checkout $(BRANCH)
	@echo "✓ $(BRANCH) merged to develop (back on $(BRANCH))"

merge-to-beta: ## Merge develop → beta, push (creates beta on first use)
	@git diff --quiet && git diff --cached --quiet || { echo "✗ uncommitted changes — run 'make push-current' first"; exit 1; }
	@git fetch origin
	@git show-ref --verify --quiet refs/heads/beta || git branch beta origin/develop
	@git checkout beta
	@git pull --rebase origin beta 2>/dev/null || true
	@git merge --no-ff develop -m "merge: develop → beta"
	@git push -u origin beta
	@git checkout $(BRANCH)
	@echo "✓ develop merged to beta (back on $(BRANCH))"

merge-to-stable: ## Merge beta → stable, push
	@git diff --quiet && git diff --cached --quiet || { echo "✗ uncommitted changes — run 'make push-current' first"; exit 1; }
	@git fetch origin
	@git checkout stable && git pull --rebase origin stable
	@git merge --no-ff beta -m "merge: beta → stable"
	@git push origin stable
	@git checkout $(BRANCH)
	@echo "✓ beta merged to stable (back on $(BRANCH))"
