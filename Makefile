.PHONY: localhost build deploy clean update-cv

localhost: update-cv
	bundle exec jekyll serve -l -H localhost --verbose

build: update-cv
	bundle exec jekyll build  

update-cv:
	bash scripts/update-cv.sh

deploy: 
	make clean
	make build
	mv _site public_html
	rsync -avz --delete public_html/ jose.castellanosjoo@moons.cs.unm.edu:~/public_html/

clean:
	rm -rf _site
	rm -rf public_html
