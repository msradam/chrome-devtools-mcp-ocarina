# Override the binary with `make test OCARINA=./ocarina`.
OCARINA ?= ocarina

.PHONY: test smoke health validate
test: smoke health

smoke: ; $(OCARINA) play rondos/smoke.yaml
health: ; $(OCARINA) play rondos/health-check.yaml

validate: ; @for f in rondos/*.yaml; do $(OCARINA) validate $$f; done
