.PHONY: all up down down-v env env-force status stop-all clean clean-vol reset re
NO_DIR = --no-print-directory
MAKE := $(MAKE) $(NO_DIR)
NAME = MessagingService

all:
	@$(MAKE) $(NAME)

$(NAME): env
	docker network create --internal api-network || true
	docker compose up -d --build --force-recreate --remove-orphans

env:
	@chmod +x ./setup_env.sh
	@./setup_env.sh --non-interactive

env-force:
	@chmod +x ./setup_env.sh
	@./setup_env.sh --non-interactive --force

up:
	docker compose up -d

down:
	docker compose down

down-v:
	docker compose down -v

status:
	@docker image ls
	@docker ps -a

stop-all:
	docker stop $(shell docker ps -q)

clean:
	docker system prune --all -f

clean-vol:
	docker volume rm $(shell docker volume ls -q)

reset:
	@$(MAKE) stop-all || true
	@$(MAKE) clean  || true
	@$(MAKE) clean-vol || true

re: clean all
