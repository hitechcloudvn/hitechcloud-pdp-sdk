<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Consent API: Banner đồng ý cookie và biên nhận đồng ý cho website, gọi được từ 11 ngôn ngữ"></p>

# SDK HiTechCloud Consent API

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi Consent API của HiTechCloud PDP Suite: phát script banner, trả cấu hình website và lưu từng lựa chọn kèm biên nhận chứng minh không bị sửa. Dành cho chủ website và agency. Bạn cần khoá website tạo trong cổng. Đây là phần mềm, không phải tư vấn pháp lý.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-pdp-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-pdp-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Ba lời gọi công khai: Script banner; Cấu hình website; Ghi nhận đồng ý; Giao diện riêng; Cho cả máy chủ và di động; Không cần quản lý khoá"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Lấy cấu hình → Hiện mục đích → Ghi nhận → Giữ biên nhận"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://pdp-consent.hitechcloud.vn/v1` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://pdp.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-pdp-laravel](https://github.com/hitechcloudvn/hitechcloud-pdp-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/releases/download/v0.2.1/hitechcloud-pdp-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-pdp @ git+https://github.com/hitechcloudvn/hitechcloud-pdp-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-pdp-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/pdp-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/pdp-sdk)) |
| Java 17+ | tải `hitechcloud-pdp-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-pdp:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Pdp.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.Pdp` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-pdp", git: "https://github.com/hitechcloudvn/hitechcloud-pdp-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-pdp` ([crates.io](https://crates.io/crates/hitechcloud-pdp)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-pdp-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-pdp-sdk.git", from: "0.2.1")`, product `HiTechCloudPdp` |
| Dart 3.3+ / Flutter | `hitechcloud_pdp: {git: {url: https://github.com/hitechcloudvn/hitechcloud-pdp-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_pdp` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Pdp } from "hitechcloud-pdp";

const client = new Pdp();
```

**Python**

```python
from hitechcloud_pdp import Pdp

client = Pdp()  # đọc HITECHCLOUD_PDP_* từ biến môi trường
```

**Go**

```go
client, err := pdp.NewClient(pdp.Options{}) // đọc HITECHCLOUD_PDP_*
```

**Kotlin**

```kotlin
val client = Pdp() // đọc HITECHCLOUD_PDP_*
```

**Swift**

```swift
let client = try Pdp() // đọc HITECHCLOUD_PDP_*
```

**Dart / Flutter**

```dart
final client = Pdp(); // đọc HITECHCLOUD_PDP_*
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_PDP_URL` | URL gốc (mặc định `https://pdp-consent.hitechcloud.vn/v1`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Không có khoá bí mật: khoá công khai (`pk_…`) xác định website. `POST /consents` chỉ được nhận khi header `Origin` khớp một origin đã khai báo của website (`403 origin_not_allowed`), nên lời gọi này dành cho trình duyệt. Máy chủ muốn ghi nhận đồng ý phải gửi header `Origin` khớp.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `consent` | GET | `/banner.js` | Mã nhúng banner đồng ý (`<script src=".../v1/banner.js" data-site="pk_…">`). |
| `consent` | GET | `/open/sites/{pk}/config` | Cấu hình banner hiện hành của site: version, policy_url, dsr_url, texts, purposes, theme, default_lang (CORS *, cache 60 s). |
| `consent` | POST | `/open/sites/{pk}/consents` | Ghi nhận quyết định đồng ý của khách truy cập, trả biên nhận {receipt, proof, created_at, choices}. Origin phải nằm trong danh sách origin của site (gọi từ trình duyệt). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error":"<code>"}  (site_not_found 404, origin_not_allowed 403, bad_action/bad_version/field_required/field_too_long 400, too_large 413, rate_limited/monthly_quota_reached 429)`.

## Giới hạn

Ghi đồng ý: 30 lượt mỗi phút theo website và IP, thân tối đa 8 KB. Hạn mức gói: 100.000 lượt mỗi tháng (`429 monthly_quota_reached`).

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
