# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Add `activeProfile` (default `prod`, `global.activeProfile` wins). With `prod`, the NetworkPolicy `<release>` denies all traffic to and from the oauth2-proxy pods, then allows ingress from Traefik on the HTTP port and egress to DNS, Traefik (Keycloak) and `networkPolicy.extraEgress` ([DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)).

### Changed

- Turn off the ServiceAccount token mount. oauth2-proxy does not call the Kubernetes API ([DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)).

### Fixed

## [0.1.0] - 2026-11-08

[Unreleased]: https://github.com/raulstechtips/oauth2-proxy/compare/0.1.0...HEAD
[0.1.0]: https://github.com/raulstechtips/oauth2-proxy/releases/tag/0.1.0
