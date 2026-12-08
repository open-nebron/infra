.DEFAULT_GOAL := help
.PHONY: help up-all up-infra up-auth up-core up-chat up-voice up-spaces up-recommendation up-notifications up-bots up-messaging \
        down down-auth down-core down-chat down-voice down-spaces down-recommendation down-notifications down-bots \
        logs logs-auth logs-core logs-chat logs-voice logs-spaces logs-recommendation logs-notifications logs-bots \
        ps dev-auth dev-core dev-chat dev-voice dev-spaces dev-recommendation dev-notifications dev-bots verify reset

help:
	@echo "Nebron Local Infrastructure Orchestration"
	@echo ""
	@echo "Usage: make <target>"
	@echo ""
	@echo "Lifecycle Targets:"
	@echo "  up-all        Build and start databases, cache, storage, WebRTC, and all 6 microservices in background"
	@echo "  up-infra      Build and start core databases and infrastructure only (Mongo, Redis, Scylla, MinIO, LiveKit)"
	@echo "  up-auth       Start infra dependencies and auth-service (port 4001)"
	@echo "  up-core       Start infra dependencies, auth-service, and core-api (port 4002)"
	@echo "  up-chat       Start infra dependencies, auth-service, and chat-service (port 4003)"
	@echo "  up-voice      Start infra dependencies, auth-service, and voice-service (port 4004)"
	@echo "  up-spaces     Start infra dependencies, auth-service, core, chat, voice, and spaces-service (port 4005)"
	@echo "  up-recommendation Start infra dependencies, auth-service, and recommendation-service (port 4006)"
	@echo "  up-notifications  Start infra dependencies, auth-service, and notifications-service (port 4008)"
	@echo "  up-bots       Start infra dependencies, auth, core, chat, spaces, and bot-gateway (port 4009)"
	@echo "  up-messaging  Start infra dependencies, auth-service, core-api, and chat-service"
	@echo "  down          Stop and remove all service and infrastructure containers"
	@echo "  down-auth     Stop and remove only the auth-service container"
	@echo "  down-core     Stop and remove only the core-api container"
	@echo "  down-chat     Stop and remove only the chat-service container"
	@echo "  down-voice    Stop and remove only the voice-service container"
	@echo "  down-recommendation Stop and remove only the recommendation-service container"
	@echo ""
	@echo "Monitoring & Observability:"
	@echo "  ps            List all running containers and their health status"
	@echo "  logs          Tail logs for all services and infrastructure (last 100 lines)"
	@echo "  logs-auth     Tail logs for auth-service only"
	@echo "  logs-core     Tail logs for core-api only"
	@echo "  logs-chat     Tail logs for chat-service only"
	@echo "  logs-voice    Tail logs for voice-service only"
	@echo ""
	@echo "Development Mode (Hot Reload):"
	@echo "  dev-auth      Start auth-service in foreground development mode with live source bind mounts"
	@echo "  dev-core      Start core-api in foreground development mode with live source bind mounts"
	@echo "  dev-chat      Start chat-service in foreground development mode with live source bind mounts"
	@echo "  dev-voice     Start voice-service in foreground development mode with live source bind mounts"
	@echo ""
	@echo "Validation & Cleanup:"
	@echo "  verify        Run automated end-to-end smoke tests and integration assertions"
	@echo "  reset         Wipe all containers, named volumes, and prune docker cache for a clean state"

up-all:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces --profile recommendation --profile notifications --profile bots up -d --build

up-infra:
	docker compose --profile infra up -d --build

up-auth:
	docker compose --profile infra --profile auth up -d --build

up-core:
	docker compose --profile infra --profile auth --profile core up -d --build

up-chat:
	docker compose --profile infra --profile auth --profile chat up -d --build

up-voice:
	docker compose --profile infra --profile auth --profile voice up -d --build

up-spaces:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces up -d --build

up-recommendation:
	docker compose --profile infra --profile auth --profile recommendation up -d --build

up-notifications:
	docker compose --profile infra --profile auth --profile notifications up -d --build

up-bots:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces --profile bots up -d --build

up-messaging:
	docker compose --profile infra --profile auth --profile core --profile chat up -d --build

down:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces --profile recommendation --profile notifications --profile bots down

down-auth:
	docker compose --profile '*' rm -sf auth

down-core:
	docker compose --profile '*' rm -sf core

down-chat:
	docker compose --profile '*' rm -sf chat

down-voice:
	docker compose rm -sf voice

down-spaces:
	docker compose --profile '*' rm -sf spaces

down-recommendation:
	docker compose --profile '*' rm -sf recommendation

down-notifications:
	docker compose --profile '*' rm -sf notifications

down-bots:
	docker compose --profile '*' rm -sf bot-gateway

logs:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces --profile recommendation --profile notifications --profile bots logs -f --tail=100

logs-auth:
	docker compose --profile '*' logs -f --tail=100 auth

logs-core:
	docker compose --profile '*' logs -f --tail=100 core

logs-chat:
	docker compose --profile '*' logs -f --tail=100 chat

logs-voice:
	docker compose logs -f --tail=100 voice

logs-spaces:
	docker compose --profile '*' logs -f --tail=100 spaces

logs-recommendation:
	docker compose --profile '*' logs -f --tail=100 recommendation

logs-notifications:
	docker compose --profile '*' logs -f --tail=100 notifications

logs-bots:
	docker compose --profile '*' logs -f --tail=100 bot-gateway

ps:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces --profile recommendation --profile notifications --profile bots ps

dev-auth:
	docker compose --profile infra --profile auth -f docker-compose.yml -f docker-compose.dev.yml up auth

dev-core:
	docker compose --profile infra --profile auth --profile core -f docker-compose.yml -f docker-compose.dev.yml up core

dev-chat:
	docker compose --profile infra --profile auth --profile chat -f docker-compose.yml -f docker-compose.dev.yml up chat

dev-voice:
	docker compose --profile infra --profile auth --profile voice -f docker-compose.yml -f docker-compose.dev.yml up voice

dev-spaces:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces -f docker-compose.yml -f docker-compose.dev.yml up spaces

dev-recommendation:
	docker compose --profile infra --profile auth --profile recommendation -f docker-compose.yml -f docker-compose.dev.yml up recommendation

dev-notifications:
	docker compose --profile infra --profile auth --profile notifications -f docker-compose.yml -f docker-compose.dev.yml up notifications

dev-bots:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces --profile bots -f docker-compose.yml -f docker-compose.dev.yml up bot-gateway

verify:
	./scripts/verify.sh

reset:
	docker compose --profile infra --profile auth --profile core --profile chat --profile voice --profile spaces --profile recommendation --profile notifications --profile bots down -v && docker system prune -f
