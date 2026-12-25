#!/bin/sh

coverage_dir=coverage

has_test_tasks() {
  mise tasks ls --no-header --hidden 2>/dev/null | awk '{ print $1 }' | grep -q '^test:'
}

reset_coverage() {
  rm -rf "$coverage_dir"
  mkdir -p "$coverage_dir"
}
