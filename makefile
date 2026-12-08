SHELL := /bin/bash

.PHONY: xcode path pip ansible galaxy install provision

# Default target
.DEFAULT_GOAL := help

help: ## Show this help message
	@echo "Available targets:"
	@fgrep -h "##" $(MAKEFILE_LIST) | grep -v fgrep | sed -e 's/\([^:]*\):[^#]*##\(.*\)/  \1|\2/' | column -t -s '|'

xcode: ## Install Xcode
	@xcode-select --install
	@echo "Xcode installed"

path: ## Set PATH
	@export PATH="$HOME/Library/Python/3.9/bin:/opt/homebrew/bin:$PATH"
	@echo "Python PATH set"

pip: ## Install pip
	@sudo pip3 install --upgrade pip
	@echo "pip installed"
	@echo "pip upgraded"

ansible: ## Install ansible
	@pip3 install ansible
	@echo "ansible installed"

galaxy: ## Install ansible galaxy
	@ansible-galaxy install -r requirements.yml
	@echo "ansible galaxy installed"

install: xcode path pip ansible galaxy ## Install dependencies
	@echo "Dependencies installed"

provision: ## Provision the machine
	@ansible-playbook main.yml --ask-become-pass
	@echo "Provisioned the machine"

games: ## Install game support
	@echo "Upgrading brew"
	@brew upgrade
	@echo "Trusting Sikarugir-App/sikarugir"
	@brew trust Sikarugir-App/sikarugir
	@echo "Installing Sikarugir-App/sikarugir/sikarugir"
	@brew install --cask Sikarugir-App/sikarugir/sikarugir
	@echo "Installing Rosetta"
	@/usr/sbin/softwareupdate --install-rosetta --agree-to-license
	@echo "Game support installed"