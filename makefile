NGINX_STORAGE_PATH = ./src/requirements/nginx/volume
WORDPRESS_STORAGE_PATH = ./src/requirements/wordpress/volume
DB_STORAGE_PATH = ./src/requirements/mariadb/volume

all:
	mkdir -p $(NGINX_STORAGE_PATH)
	mkdir -p $(WORDPRESS_STORAGE_PATH)
	mkdir -p $(DB_STORAGE_PATH)
	cd src && docker compose up -d

clean:
	cd src && docker compose down

fclean:
	cd src && docker compose down -v
	rm -rf $(NGINX_STORAGE_PATH)
	rm -rf $(WORDPRESS_STORAGE_PATH)
	rm -rf $(DB_STORAGE_PATH)

re:
	make fclean
	make all

.PHONY: all clean fclean re