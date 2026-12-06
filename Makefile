.PHONY: localhost build deploy clean update-cv

DEPLOY_USER ?= jose.castellanosjoo
DEPLOY_HOST ?= moons.cs.unm.edu
DEPLOY_PATH ?= ~/public_html/

localhost: update-cv
	bundle exec jekyll serve -l -H localhost --verbose

build: update-cv
	bundle exec jekyll build  

update-cv:
	bash scripts/update-cv.sh

deploy: 
	$(MAKE) clean
	$(MAKE) build
	mv _site public_html
	rsync -avz --delete public_html/ "$(DEPLOY_USER)@$(DEPLOY_HOST):$(DEPLOY_PATH)"

clean:
	rm -rf _site
	rm -rf public_html
