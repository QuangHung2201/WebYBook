SHELL := /bin/bash

REGISTRY ?= dothaison1
TAG ?= latest

.PHONY: up down logs build reset-db seed-local docker-push docker-push-mysql-demo ec2-up

up:
	docker compose up -d --build

down:
	docker compose down

logs:
	docker compose logs -f

build:
	docker compose build

# Xoá volume MySQL rồi nạp lại schema + seed từ Backend/database/init.
reset-db:
	docker compose down -v
	docker compose up -d --build

# Nạp lại seed vào database đang chạy (giữ nguyên schema).
seed-local:
	docker compose exec -T mysql mysql -uroot -p$${MYSQL_ROOT_PASSWORD:-root123} webybook < Backend/database/init/02-seed.sql

# Tag and push the images built by `docker compose build`.
docker-push:
	docker tag webybook-backend:latest $(REGISTRY)/webybook-backend:$(TAG)
	docker tag webybook-backend:latest $(REGISTRY)/webybook-backend:latest
	docker tag webybook-frontend:latest $(REGISTRY)/webybook-frontend:$(TAG)
	docker tag webybook-frontend:latest $(REGISTRY)/webybook-frontend:latest
	docker push $(REGISTRY)/webybook-backend:$(TAG)
	docker push $(REGISTRY)/webybook-backend:latest
	docker push $(REGISTRY)/webybook-frontend:$(TAG)
	docker push $(REGISTRY)/webybook-frontend:latest

docker-push-mysql-demo:
	docker build -f deploy/ec2-demo/mysql/Dockerfile \
		-t $(REGISTRY)/webybook-mysql-demo:$(TAG) \
		-t $(REGISTRY)/webybook-mysql-demo:latest \
		Backend/database/init
	docker push $(REGISTRY)/webybook-mysql-demo:$(TAG)
	docker push $(REGISTRY)/webybook-mysql-demo:latest

# Run on EC2 from the deploy/ec2 directory.
ec2-up:
	docker compose pull
	docker compose up -d --remove-orphans
