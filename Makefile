COMPOSE=docker compose
COMPOSE_FILE = ./srcs/docker-compose.yml
DOCKER = $(COMPOSE) -f $(COMPOSE_FILE)

build:
# 	mkdir -p ~/data/wp_data
# 	mkdir -p ~/data/db_data
	$(DOCKER) up --build

kill:
	$(DOCKER) kill

down:
	$(DOCKER) down

clean:
	$(DOCKER) down -v

fclean: clean
# 	rm -r ~/data/wp_data
# 	rm -r ~/data/db_data
	docker system prune -af

rebuild:
	$(DOCKER) down -v
	$(DOCKER) build --no-cache
	$(DOCKER) up
