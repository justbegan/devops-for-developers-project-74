compose-setup:
	cp -n .env.example .env
	docker compose run --rm --build app make setup

compose:
	docker compose up

compose-test:
	docker compose -f docker-compose.yml up --abort-on-container-exit --exit-code-from app

compose-down:
	docker compose down --remove-orphans

ci:
	cp -n .env.example .env
	docker compose -p blog-test -f docker-compose.yml build app
	docker compose -p blog-test -f docker-compose.yml up --no-build --pull never --abort-on-container-exit --exit-code-from app; \
	code=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$code
