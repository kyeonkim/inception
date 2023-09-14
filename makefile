WORDPRESS_STORAGE_PATH = /home/kyeonkim/data/WordPress
DB_STORAGE_PATH = /home/kyeonkim/data/DB

all:
	mkdir -p $(WORDPRESS_STORAGE_PATH)
	mkdir -p $(DB_STORAGE_PATH)
	cd src && docker compose up -d

clean:
	cd src && docker compose down

fclean:
	cd src && docker compose down -v
	docker image prune -af
	rm -rf $(DB_STORAGE_PATH)
	rm -rf $(WORDPRESS_STORAGE_PATH)

re:
	make fclean
	make all

.PHONY: all clean fclean re