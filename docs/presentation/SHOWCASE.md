<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Consent API SDK"></p>

# HiTechCloud Consent API SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Cookie consent banner and consent receipts for websites, callable from 11 languages.

Download: [PowerPoint](hitechcloud-pdp-sdk-en.pptx) · [PDF](hitechcloud-pdp-sdk-en.pdf)

## A choice you can show later

| Before | With this project |
| --- | --- |
| The banner stores the choice in a cookie only | The choice is recorded with an integrity receipt |
| Purposes are written into the page by hand | The site configuration comes from the portal |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## Three public calls

<img src="images/features-en.png" alt="Banner script; Site configuration; Record consent; Own interface; Server and mobile languages; No API key to manage">

## A visitor makes a choice

<img src="images/flow-en.png" alt="Load the config → Show purposes → Record → Keep the receipt">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 3 endpoints |
| Endpoint groups: 1 | consent |
| hitechcloud-pdp-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Create the site or page in the portal and publish it
2. Install the package for your language, see the Install table
3. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/pdp-sdk
cargo add hitechcloud-pdp

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-pdp-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Know this first

- **Origin must match.** Consent is accepted only with an Origin allowed for the site; a server call has to send that header
- **You remain the controller.** The software records choices; the lawful basis and the texts are your responsibility
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-pdp-sdk-en.pdf)
