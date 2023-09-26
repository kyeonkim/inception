WORDPRESS_STORAGE_PATH = /home/kyeonkim/data/Server
DB_STORAGE_PATH = /home/kyeonkim/data/DB

all:
	mkdir -p $(WORDPRESS_STORAGE_PATH)
	mkdir -p $(DB_STORAGE_PATH)
	cd srcs && docker compose up -d

clean:
	cd srcs && docker compose down -v
	docker image prune -af

fclean:
	cd srcs && docker compose down -v
	docker image prune -af
	rm -rf $(DB_STORAGE_PATH)
	rm -rf $(WORDPRESS_STORAGE_PATH)

re:
	make fclean
	make all

.PHONY: all clean fclean re