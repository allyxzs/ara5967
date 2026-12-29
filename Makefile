CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5967-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5967 demo
grafico:
	./bin/ara5967 grafico assets/grafico.svg
serve:
	./bin/ara5967 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5967 demo
	./bin/ara5967 grafico /tmp/ara5967-grafico.svg
	diff assets/grafico.svg /tmp/ara5967-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5967-bin
clean:
	rm -f bin/ara5967-bin
