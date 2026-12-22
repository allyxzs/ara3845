CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3845-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3845 demo
grafico:
	./bin/ara3845 grafico assets/grafico.svg
serve:
	./bin/ara3845 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3845 demo
	./bin/ara3845 grafico /tmp/ara3845-grafico.svg
	diff assets/grafico.svg /tmp/ara3845-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3845-bin
clean:
	rm -f bin/ara3845-bin
