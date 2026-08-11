# Execution order for the analysis. This file is the only statement of it.
#
# collect is the only stage that touches the network. Naver DataLab and Google
# Trends return relative, re-normalized samples: a re-collection replaces
# data/raw/ wholesale and is a new dated snapshot — never merge rows from
# different collection dates into one series.
#
# collect-naver needs NAVER_CLIENT_ID / NAVER_CLIENT_SECRET in the
# environment, sourced from ~/.config/life-secrets/ — never inline them.

PY := .venv/bin/python

.PHONY: help collect collect-naver collect-gt-global collect-gt-korea \
        analyze figures manuscript verify clean

help:
	@grep -E '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) | sed 's/:.*## /\t/'

## --- collection (network; see credential note above)
collect: collect-naver collect-gt-global collect-gt-korea ## all three collectors, one snapshot

collect-naver: ## 180 Naver DataLab calls (6 keywords x 10 ages x 3 genders) -> data/raw/naver_rsv_all.csv
	$(PY) code/collect/collect_naver.py

collect-gt-global: ## GT worldwide prejuvenation terms -> data/raw/gt_global_prejuvenation.csv
	$(PY) code/collect/collect_gt_global.py

collect-gt-korea: ## GT Korea lifting keywords -> data/raw/gt_korea_lifting.csv (cross-validation)
	$(PY) code/collect/collect_gt_korea.py

## --- analysis (offline, deterministic from data/raw)
analyze: ## full offline pipeline: processed datasets, every table, every figure
	$(PY) code/analyze/process.py
	$(PY) code/analyze/approach_a.py
	$(PY) code/analyze/approach_b.py
	$(PY) code/analyze/joinpoint.py
	$(PY) code/analyze/sensitivity_platform.py
	$(PY) code/analyze/post_hoc_power.py
	$(PY) code/analyze/gt_korea_validation.py
	$(PY) code/analyze/figures.py

figures: ## figures only (needs tables from a prior analyze)
	$(PY) code/analyze/figures.py

## --- manuscript
manuscript: ## reassemble sections -> build/draft.md (original monolith order)
	@mkdir -p build
	@cat manuscript/sections/00-title-authors.md \
	     manuscript/sections/01-abstract.md \
	     manuscript/sections/02-introduction.md \
	     manuscript/sections/03-methods.md \
	     manuscript/sections/04-results.md \
	     manuscript/sections/05-discussion.md \
	     manuscript/sections/06-statements.md \
	     manuscript/sections/07-references.md \
	     manuscript/sections/08-figures.md \
	     manuscript/sections/09-supplementary.md \
	     manuscript/sections/10-abbreviations.md \
	     > build/draft.md
	@echo "build/draft.md rebuilt"

verify: ## compile-check every script, then re-run the pipeline and fail if tracked outputs changed
	$(PY) -m py_compile code/collect/*.py code/analyze/*.py
	$(MAKE) analyze
	@git diff --exit-code --stat data/processed/ output/tables/ \
	  && echo "verify: processed data and tables reproduce the committed values" \
	  || { echo "verify: tracked outputs CHANGED — inspect before committing"; exit 1; }

clean: ## remove rebuildable artifacts (never data/raw)
	rm -rf build code/**/__pycache__
