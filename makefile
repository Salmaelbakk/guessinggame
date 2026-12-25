
.PHONY: all

all:
	@echo "---" > README.md
	@echo "layout: default" >> README.md
	@echo "title: Guessing Game" >> README.md
	@echo "permalink: /" >> README.md
	@echo "---" >> README.md
	@echo "" >> README.md
	@echo "# Guessing Game" >> README.md
	@echo "" >> README.md
	@echo "A Bash program that asks users to guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "- Execution date and time: $$(date)" >> README.md
	@echo "- Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> README.md
