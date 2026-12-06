.PHONY: localhost localhost-unm build build-github build-unm deploy deploy-unm clean update-cv

DEPLOY_USER ?= jose.castellanosjoo
DEPLOY_HOST ?= moons.cs.unm.edu
DEPLOY_PATH ?= ~/public_html/
DEPLOY_SSH ?= ssh -o ConnectTimeout=15 -o ServerAliveInterval=30 -o ServerAliveCountMax=6

localhost: update-cv
	bundle exec jekyll serve --config _config.yml --destination _site -l -H localhost --verbose

localhost-unm: update-cv
	bundle exec jekyll serve --config _config.yml,_config.unm.yml --destination _site -l -H localhost --verbose

build: build-github

build-github: update-cv
	bundle exec jekyll build --config _config.yml --destination _site_github

build-unm: update-cv
	bundle exec jekyll build --config _config.yml,_config.unm.yml --destination _site_unm

update-cv:
	bash scripts/update-cv.sh

deploy: deploy-unm

deploy-unm: build-unm
	rsync -avz --partial --delay-updates --delete-after -e "$(DEPLOY_SSH)" _site_unm/ "$(DEPLOY_USER)@$(DEPLOY_HOST):$(DEPLOY_PATH)"

clean:
	rm -rf _site
	rm -rf _site_github
	rm -rf _site_unm
	rm -rf public_html
