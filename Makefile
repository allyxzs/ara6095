CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6095-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6095 demo
grafico:
	./bin/ara6095 grafico assets/grafico.svg
serve:
	./bin/ara6095 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6095 demo
	./bin/ara6095 grafico /tmp/ara6095-grafico.svg
	diff assets/grafico.svg /tmp/ara6095-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6095-bin
clean:
	rm -f bin/ara6095-bin
