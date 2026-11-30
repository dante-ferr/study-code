.PHONY: compile test clean

compile: calc

calc: parser.y lexer.l
	bison -d -o parser.tab.c parser.y
	flex -o lexer.c lexer.l
	gcc -o calc parser.tab.c lexer.c

test: compile
	@ok=1; \
	for infile in tests/*.in; do \
		base=$$(basename $$infile .in); \
		expected="tests/$$base.ora"; \
		actual=$$(./calc < $$infile); \
		if [ "$$actual" = "$$(cat $$expected)" ]; then \
			echo "PASS: $$base"; \
		else \
			echo "FAIL: $$base"; \
			echo "--- esperado ---"; cat $$expected; echo; \
			echo "--- obtido ---"; echo "$$actual"; \
			ok=0; \
		fi; \
	done; \
	[ $$ok -eq 1 ] && echo "Todos os testes passaram." || (echo "Alguns testes falharam."; exit 1)

clean:
	rm -f calc parser.tab.c parser.tab.h lexer.c
