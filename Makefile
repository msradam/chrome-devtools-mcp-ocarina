# Override the binary with `make test OCARINA=./ocarina`.
OCARINA ?= ocarina

.PHONY: test smoke health multipage flow validate
test: smoke health multipage flow

smoke: ; $(OCARINA) play rondos/smoke.yaml
health: ; $(OCARINA) play rondos/health-check.yaml
multipage: ; $(OCARINA) play rondos/multi-page.yaml
flow: ; $(OCARINA) play rondos/flow.yaml

validate: ; @for f in rondos/*.yaml; do $(OCARINA) validate $$f; done
