.PHONY: venv freeze install test build clean
venv:
	poetry env use python3
freeze:
	poetry run pip freeze > requirements.txt
install:
	poetry install
test:
	poetry install
	poetry run pytest -q
clean:
	rm -rf build dist *.egg-info .venv .pytest_cache .coverage htmlcov
build:
	poetry build