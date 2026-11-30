.PHONY: compile test clean

compile: symtab_test

symtab_test: main.c symtab.c symtab.h
	gcc -o symtab_test main.c symtab.c

test: compile
	@ok=1; \
	for infile in tests/*.in; do \
		base=$$(basename $$infile .in); \
		expected="tests/$$base.ora"; \
		actual=$$(./symtab_test < $$infile); \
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
	rm -f symtab_test
