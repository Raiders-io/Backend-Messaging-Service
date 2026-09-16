.PHONY : all clean fclean re debug debug-print Messaging env
NO_DIR = --no-print-directory
MAKE := $(MAKE) $(NO_DIR)

all:
	docker network create --internal api-network || true
	chmod +x start.sh
	./start.sh -i

up:
	docker compose up -d

down:
	docker compose down

down-volumes:
	docker compose down -v

status:
	docker ps
