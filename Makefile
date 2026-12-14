NAME := inception
COMPOSE := cd srcs && docker compose
DATA_DIR := /home/flazarof/data

all: $(NAME)

$(NAME):
	@mkdir -p $(DATA_DIR)/mariadb $(DATA_DIR)/wordpress $(DATA_DIR)/static_site
	@$(COMPOSE) up -d --build

build:
	@$(COMPOSE) build --no-cache

up:
	@mkdir -p $(DATA_DIR)/mariadb $(DATA_DIR)/wordpress $(DATA_DIR)/static_site
	@$(COMPOSE) up -d --build

down:
	@$(COMPOSE) down

clean:
	@$(COMPOSE) down -v --remove-orphans
	@docker run --rm -v $(DATA_DIR):/data alpine:3.20 sh -c 'find /data -mindepth 1 -delete'

re: clean all

.PHONY: all build up down clean re
