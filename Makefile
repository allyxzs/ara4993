CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4993-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4993 demo
grafico:
	./bin/ara4993 grafico assets/grafico.svg
serve:
	./bin/ara4993 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4993 demo
	./bin/ara4993 grafico /tmp/ara4993-grafico.svg
	diff assets/grafico.svg /tmp/ara4993-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4993-bin
clean:
	rm -f bin/ara4993-bin
