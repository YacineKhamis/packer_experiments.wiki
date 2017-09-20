BASE_NAME=index
OUTPUT=_build

html: prepare
	cp -R images $(OUTPUT)/html
	asciidoctor *.adoc -D $(OUTPUT)/html

pdf: prepare
	asciidoctor -r asciidoctor-pdf -b pdf *.adoc \
		-o $(OUTPUT)/pdf/readme.pdf

prepare:
	mkdir -p $(OUTPUT)

clean:
	rm -Rf $(OUTPUT)

serve:
	"$(echo test serve)"
