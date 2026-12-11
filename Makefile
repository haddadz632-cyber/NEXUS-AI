.PHONY: install run test coverage lint docker docker-run clean

install:
	pip install -e ".[dev]"

run:
	python main.py

test:
	python -m pytest tests/ -v

coverage:
	python -m pytest tests/ --cov=nexus --cov-report=term-missing

lint:
	ruff check nexus/ tests/ || true

docker:
	docker build -t nexus-ai:latest .

docker-run:
	docker compose up -d

clean:
	rm -rf data/*.db data/*.db-* data/logs/*.log data/models/*.joblib .pytest_cache .ruff_cache
