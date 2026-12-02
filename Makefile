.Phony: help run routes health

help:
	@echo COMMANDS:
	@echo "make run		Run server in debug mode"
	@echo "make routes		Check available routes in the API"
	@echo "make health		Check the health of the API server"

run:
	uv run flask --app app run --debug

routes:
	uv run flask --app app routes

health:
	http http://$(HOST):$(PORT)/health