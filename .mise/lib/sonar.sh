#!/bin/sh

properties=sonar-project.properties

fail() {
  echo "sonar: $1" >&2
  echo "see docs/guides/10-sonarqube.md" >&2
  exit 1
}

sonar_property() {
  sed -n "s/^$1=//p" "$properties"
}

allows_http() {
  [ "${SONAR_ALLOW_HTTP:-}" = true ]
}

check_token() {
  [ -n "${SONAR_TOKEN:-}" ] || fail "SONAR_TOKEN is not set"
}

check_url() {
  url=${SONAR_HOST_URL:-}
  case $url in
    '') fail "SONAR_HOST_URL is not set" ;;
    https://?*) ;;
    http://localhost | http://localhost[:/]*) ;;
    http://127.0.0.1 | http://127.0.0.1[:/]*) ;;
    http://?*) allows_http || fail "SONAR_HOST_URL uses http, set SONAR_ALLOW_HTTP=true to send the token unencrypted" ;;
    *) fail "SONAR_HOST_URL must start with https://, got '$url'" ;;
  esac
}

check_properties() {
  [ -f "$properties" ] || fail "$properties is missing"
  [ -n "$(sonar_property sonar.projectKey)" ] || fail "sonar.projectKey is empty in $properties"
  if grep -Eq '^sonar\.(token|login|password)=' "$properties"; then
    fail "remove the credentials from $properties, use SONAR_TOKEN"
  fi
}

check_sonar_settings() {
  check_token
  check_url
  check_properties
}
