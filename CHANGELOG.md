# Change Log
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/)
and this project adheres to [Semantic Versioning](http://semver.org/).

## [2.2.2] - 2026-12-17

- ca-certificates -> 20240203~20.04.1 or later with emSign ECC Root CA - G3 and AAA Certificate Services deselected, and certifi -> 2026.10.19 or later, so neither trusts the two roots that chain to the compromised eMudhra intermediates
- Both also drop other roots Mozilla has removed since 2.2.1's versions, 20 from the OS bundle (such as DST Root CA X3 and the TrustCor roots) and 62 from certifi (such as DigiCert Global Root CA, GlobalSign Root CA and Baltimore CyberTrust Root), and add newer ones
- Built on the 2.2.1 image, so every other package is unchanged

## [2.2.1] - 2020-05-31

- Nest keep-alive script within app folder (https://github.com/civisanalytics/civis-services-shiny/pull/33)

## [2.2.0] - 2020-05-31

- An enhanced demo app is now available (https://github.com/civisanalytics/civis-services-shiny/pull/29)

## [2.1.0] - 2020-04-19

- datascience-r -> 4.0.4

## [2.0.1] - 2020-11-30

- datascience-r -> 4.0.2

## [2.0.0] - 2020-08-10

- datascience-r -> 4.0.1

## [1.6.0] - 2020-04-15

- Upgraded datascience-r from 3.2.0 -> 3.3.0

## [1.5.1] - 2020-02-27

- Upgraded datascience-r from 3.2.0 -> 3.2.1

## [1.5.0] - 2019-01-07

- Upgraded base image datascience-r from 3.1.0 -> 3.2.0
- Added 15 additional shiny adjacent packages
- Added geospatial dependencies

## [1.4.0] - 2019-09-09

- Upgraded base image datascience-r from 3.0.0 -> 3.1.0

## [1.3.0] - 2019-06-21

- Upgraded base image datascience-r from 2.8.0 -> 3.0.0

## [1.2.0] - 2019-02-13

- Upgraded base image datascience-r from 2.7.0 -> 2.8.0

## [1.1.0] - 2018-07-27

### Changed
- Upgraded base image datascience-r from 2.3.0 -> 2.7.0
- Migrate CircleCI build from v1.0 to v2.0

## [1.0.4] - 2018-03-05

### Added
- A default shiny app present in app directory.

## [1.0.3] - 2018-02-08

### Removed
- `install_deps` parameter removed

## [1.0.2] - 2017-12-19

### Added
- `GITHUB_PAT` environment variable set from `REPO_HTTP_TOKEN`

## [1.0.1] - 2017-12-07

### Added
- Functionality to put shiny apps in a non-root directory.

## [1.0.0] - 2017-12-01

### Added
- Initial release.
