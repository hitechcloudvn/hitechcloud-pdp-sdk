# hitechcloud-pdp (Rust)

Official Rust SDK for HiTechCloud PDP Suite — Consent API. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-pdp = { git = "https://github.com/hitechcloudvn/hitechcloud-pdp-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_pdp::{Client, Options};

# async fn run() -> Result<(), hitechcloud_pdp::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_PDP_URL
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
