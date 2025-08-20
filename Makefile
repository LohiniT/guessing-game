README=README.md
SCRIPT=guessinggame.sh

all:
	@echo "# Guessing Game Project" > $(README)
	@echo "" >> $(README)
	@echo "Generated on: $$(date)" >> $(README)
	@echo "" >> $(README)
	@echo "Number of lines in $(SCRIPT): $$(wc -l < $(SCRIPT))" >> $(README)

