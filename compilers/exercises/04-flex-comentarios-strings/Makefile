.PHONY: compile test clean

compile: lexer

lexer: lexer.l
	flex -o lexer.c lexer.l
	gcc -o lexer lexer.c

test: compile
	@ok=1; \
	for infile in tests/*.in; do \
		base=$$(basename $$infile .in); \
		expected="tests/$$base.ora"; \
		actual=$$(./lexer < $$infile); \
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
	rm -f lexer lexer.c
