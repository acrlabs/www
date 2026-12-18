serve site:
	uv run mkdocs serve --watch-theme -f {{site}}.yml --livereload

build site:
	uv run mkdocs build -f {{site}}.yml

publish site: (build site)
    rsync -a --delete -e "ssh" site/{{site}}/* github@evokewonder.com:/var/www/{{site}}/.
