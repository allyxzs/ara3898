CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3898-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3898 demo
grafico:
	./bin/ara3898 grafico assets/grafico.svg
serve:
	./bin/ara3898 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3898 demo
	./bin/ara3898 grafico /tmp/ara3898-grafico.svg
	diff assets/grafico.svg /tmp/ara3898-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3898-bin
clean:
	rm -f bin/ara3898-bin
