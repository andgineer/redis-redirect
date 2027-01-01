#!make

unexport CONDA_PREFIX  # if conda is installed, it will mess with the virtual env

version:
	@python -c "from redis_redirect.version import VERSION; print(VERSION)"

ver-bug:
	python scripts/release.py bug

ver-feature:
	python scripts/release.py feature

ver-release:
	python scripts/release.py release

reqs:
	pre-commit autoupdate
	bash ./scripts/compile_requirements.sh
	pip install -r requirements.dev.txt
