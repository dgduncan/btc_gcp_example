.PHONY: up apply plan upgrade

up:
	docker compose up --build

# ********** OPENTOFU **********

apply:
	cd opentofu/v1/prod && tofu apply --auto-approve

plan:
	cd opentofu/v1/prod && tofu plan

upgrade:
	cd opentofu/v1/prod && tofu init -upgrade