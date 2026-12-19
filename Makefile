.PHONY: test review approve

test:
	python3 tests/visual.py test

review:
	python3 tests/visual.py review

approve:
	python3 tests/visual.py approve $(SCENES)
