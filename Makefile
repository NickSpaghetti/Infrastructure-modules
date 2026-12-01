.DEFAULT_GOAL := help
.PHONY: help fmt validate

help:				## Show help menu
	@grep -E '^[a-zA-Z_\%-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

fmt:				## Format all OpenTofu files
	@mise exec -- tofu fmt -recursive

validate:			## Format-check and validate every module
	@mise exec -- tofu fmt -check -recursive
	@for dir in modules/*/*; do \
		echo "Validating $$dir..."; \
		(cd "$$dir" && mise exec -- tofu init -backend=false -input=false >/dev/null && mise exec -- tofu validate) || exit $$?; \
	done
