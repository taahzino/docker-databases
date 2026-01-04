up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose restart

logs:
	docker compose logs -f

ps:
	docker compose ps

reset:
	docker compose down -v
	docker compose up -d

pull:
	docker compose pull

mysql:
	docker exec -it global_mysql mysql -uroot

postgres:
	docker exec -it global_postgres psql -U postgres -d dev

mongo:
	docker exec -it global_mongodb mongosh
