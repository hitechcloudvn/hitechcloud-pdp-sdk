<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Consent API SDK: Cookie consent banner and consent receipts for websites, callable from 11 languages"></p>

# HiTechCloud Consent API SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for the Consent API of HiTechCloud PDP Suite. It serves the banner script, returns the site configuration and stores each choice with a receipt that proves it was not altered. For website owners and agencies. You need a site key from the portal. The product is software, not legal advice.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-pdp-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-pdp-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="Three public calls: Banner script; Site configuration; Record consent; Own interface; Server and mobile languages; No API key to manage"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Load the config → Show purposes → Record → Keep the receipt"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://pdp-consent.hitechcloud.vn/v1` |
| Authentication | None (public endpoints) |
| Portal (keys, settings) | <https://pdp.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/sdk> |
| Laravel package | [hitechcloudvn/hitechcloud-pdp-laravel](https://github.com/hitechcloudvn/hitechcloud-pdp-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/releases/download/v0.2.1/hitechcloud-pdp-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-pdp @ git+https://github.com/hitechcloudvn/hitechcloud-pdp-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-pdp-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/pdp-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/pdp-sdk)) |
| Java 17+ | download `hitechcloud-pdp-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-pdp:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.Pdp.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.Pdp` once published) |
| Ruby 3.1+ | `gem "hitechcloud-pdp", git: "https://github.com/hitechcloudvn/hitechcloud-pdp-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-pdp` ([crates.io](https://crates.io/crates/hitechcloud-pdp)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-pdp-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-pdp-sdk.git", from: "0.2.1")`, product `HiTechCloudPdp` |
| Dart 3.3+ / Flutter | `hitechcloud_pdp: {git: {url: https://github.com/hitechcloudvn/hitechcloud-pdp-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_pdp` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Pdp } from "hitechcloud-pdp";

const client = new Pdp();
```

**Python**

```python
from hitechcloud_pdp import Pdp

client = Pdp()  # reads HITECHCLOUD_PDP_* from the environment
```

**Go**

```go
client, err := pdp.NewClient(pdp.Options{}) // reads HITECHCLOUD_PDP_*
```

**Kotlin**

```kotlin
val client = Pdp() // reads HITECHCLOUD_PDP_*
```

**Swift**

```swift
let client = try Pdp() // reads HITECHCLOUD_PDP_*
```

**Dart / Flutter**

```dart
final client = Pdp(); // reads HITECHCLOUD_PDP_*
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_PDP_URL` | Base URL (default `https://pdp-consent.hitechcloud.vn/v1`) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> There is no secret key: the public site key (`pk_…`) identifies the site. `POST /consents` is accepted only when the `Origin` header matches an allowed origin of the site (`403 origin_not_allowed`), so it is meant for browsers. A server that records consent has to send a matching `Origin` header.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `consent` | GET | `/banner.js` | Embeddable consent banner script (`<script src=".../v1/banner.js" data-site="pk_…" data-lang data-subject>`). |
| `consent` | GET | `/open/sites/{pk}/config` | Current banner configuration of a site: version, policy_url, dsr_url, texts, purposes, theme, default_lang (CORS *, cached 60 s). |
| `consent` | POST | `/open/sites/{pk}/consents` | Record a visitor's consent decision and get a receipt {receipt, proof, created_at, choices}. The request Origin must be one of the site's allowed origins (browser call). |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":"<code>"}  (site_not_found 404, origin_not_allowed 403, bad_action/bad_version/field_required/field_too_long 400, too_large 413, rate_limited/monthly_quota_reached 429)`.

## Limits

Consent writes: 30 per minute for each site and IP, body up to 8 KB. Plan quota: 100,000 consents a month (`429 monthly_quota_reached`).

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
