README.md: guessinggame.sh
	echo "# Jeu de devinettes (guessinggame.sh)" > README.md
	echo "" >> README.md
	echo "- Date et heure d'exécution de make : $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	echo "- Nombre de lignes dans guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md