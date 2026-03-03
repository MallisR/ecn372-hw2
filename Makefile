# Makefile for ECN 372 Homework 2
# Run: make evaluate

.PHONY: evaluate

evaluate:
	@Rscript scripts/model-fit.R > /dev/null 2>&1
	@Rscript scripts/model-test.R
