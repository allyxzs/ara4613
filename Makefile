CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4613-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4613 demo
grafico:
	./bin/ara4613 grafico assets/grafico.svg
serve:
	./bin/ara4613 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4613 demo
	./bin/ara4613 grafico /tmp/ara4613-grafico.svg
	diff assets/grafico.svg /tmp/ara4613-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4613-bin
clean:
	rm -f bin/ara4613-bin
