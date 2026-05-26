build:
	docker compose up --build

start:
	docker compose up

clean:
	docker compose down

fclean:
	docker compose down -v

fbuild:
	docker compose down -v
	docker compose build --no-cache
	docker compose up
