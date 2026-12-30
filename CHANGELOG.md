# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

- Dependency updates
  - Upgrade `jenkins-shared-library` from `1.3.0` to `2.1.1`.

### Fixed

## [1.1.0] - 2026-12-28

### Added

- [DEVSECOPS-31](https://raulstechtips.atlassian.net/browse/DEVSECOPS-31)
  - Add `renovate.json`, so Renovate opens PRs for new versions of the upstream chart and `jenkins-shared-library`.

### Changed

- Dependency updates
  - Upgrade the `oauth2-proxy` chart from `8.5.1` to `10.7.4`.

- Dependency updates
  - Upgrade `jenkins-shared-library` from `1.2.0` to `1.3.0`.
  - Upgrade the `oauth2-proxy` chart from `8.5.0` to `8.5.1`.

- [DEVSECOPS-250](https://raulstechtips.atlassian.net/browse/DEVSECOPS-250)
  - Upgrade `jenkins-shared-library` from `1.1.0` to `1.2.0`.

- Hotfix: Upgrade `jenkins-shared-library` from `1.0.0` to `1.1.0`.

### Fixed

- [DEVSECOPS-31](https://raulstechtips.atlassian.net/browse/DEVSECOPS-31)
  - Check the image name in the chart tests, but not its exact version. A version update no longer fails the tests.
  - Accept a line break at the end of `oauth2_proxy.cfg` in the chart tests, which version 10 of the upstream chart adds.

## [1.0.0] - 2026-12-12

### Added

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
    - Add `activeProfile` (default `prod`, `global.activeProfile` wins). With `prod`, the NetworkPolicy `<release>` denies all traffic to and from the oauth2-proxy pods, then allows ingress from Traefik on the HTTP port and egress to DNS, Traefik (Keycloak) and `networkPolicy.extraEgress` ([DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)).

### Changed

- [DEVSECOPS-245](https://raulstechtips.atlassian.net/browse/DEVSECOPS-245)
    - Fix CHANGELOG format.
    - Update Shared Jenkins Library to 1.0.0

- [DEVSECOPS-239](https://raulstechtips.atlassian.net/browse/DEVSECOPS-239)
    - Set `argo-deploy-targets` and `argo-release-targets` in `project-pipeline-config.yaml`. When `argo-deploy` is on, a `main` build updates `argo/dev/oauth2-proxy.yaml` in `cluster-config`; a release opens a `cluster-config` pull request for `argo/prod/oauth2-proxy.yaml`. The library no longer uses `project-name` as a default target ([DEVSECOPS-239](https://raulstechtips.atlassian.net/browse/DEVSECOPS-239)).

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
    - Turn off the ServiceAccount token mount. oauth2-proxy does not call the Kubernetes API ([DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)).

## [0.1.0] - 2026-11-08

[Unreleased]: https://github.com/raulstechtips/oauth2-proxy/compare/1.1.0...HEAD
[1.1.0]: https://github.com/raulstechtips/oauth2-proxy/compare/1.0.0...1.1.0
[1.0.0]: https://github.com/raulstechtips/oauth2-proxy/compare/0.1.0...1.0.0
[0.1.0]: https://github.com/raulstechtips/oauth2-proxy/releases/tag/0.1.0
