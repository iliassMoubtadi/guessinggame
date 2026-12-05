README.md: guessinggame.sh makefile
	@printf '# Guessing Game\n\n' > README.md
	@printf 'A Bash game that asks you to guess how many files are in the current directory.\n\n' >> README.md
	@printf -- '- **Make run date and time:** %s\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@printf -- '- **Lines of code in guessinggame.sh:** %s\n' "$$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
