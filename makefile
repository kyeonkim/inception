WORDPRESS_STORAGE_PATH = /home/kyeonkim/data/Server
DB_STORAGE_PATH = /home/kyeonkim/data/DB
SRCS_PATH = /home/kyeonkim/inception/srcs

all:
	mkdir -p $(WORDPRESS_STORAGE_PATH)
	mkdir -p $(DB_STORAGE_PATH)
	cd $(SRCS_PATH) && docker compose up -d
clean:
	cd $(SRCS_PATH) && docker compose down
fclean:
	cd $(SRCS_PATH) && docker compose down -v
	docker image prune -af
	sudo rm -rf $(DB_STORAGE_PATH)
	sudo rm -rf $(WORDPRESS_STORAGE_PATH)
re:
	make fclean
	make all
logs:
	cd $(SRCS_PATH) && docker compose logs -f
in-db:
	cd $(SRCS_PATH) && docker exec -it mariadb sh

.PHONY: all clean fclean re logs