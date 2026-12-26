CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4679-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4679 demo
grafico:
	./bin/ara4679 grafico assets/grafico.svg
serve:
	./bin/ara4679 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4679 demo
	./bin/ara4679 grafico /tmp/ara4679-grafico.svg
	diff assets/grafico.svg /tmp/ara4679-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4679-bin
clean:
	rm -f bin/ara4679-bin
