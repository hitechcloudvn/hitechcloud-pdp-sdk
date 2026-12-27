> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud PDP Suite — Consent API

[![CI](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-pdp-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Banner đồng ý cookie/xử lý dữ liệu cho website kèm biên nhận có bằng chứng toàn vẹn. PDP Suite là công cụ phần mềm, không phải tư vấn pháp lý; doanh nghiệp vẫn là bên kiểm soát dữ liệu.

Bộ SDK chính thức cho **HiTechCloud PDP Suite — Consent API** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 3 endpoint trong 1 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://pdp-consent.hitechcloud.vn/v1` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://pdp.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-pdp-laravel](https://github.com/hitechcloudvn/hitechcloud-pdp-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_PDP_URL` | URL gốc (mặc định `https://pdp-consent.hitechcloud.vn/v1`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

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

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `consent` | GET | `/banner.js` | Mã nhúng banner đồng ý (<script src=".../v1/banner.js" data-site="pk_…">). |
| `consent` | GET | `/open/sites/{pk}/config` | Cấu hình banner hiện hành của site: version, policy_url, dsr_url, texts, purposes, theme, default_lang (CORS *, cache 60 s). |
| `consent` | POST | `/open/sites/{pk}/consents` | Ghi nhận quyết định đồng ý của khách truy cập, trả biên nhận {receipt, proof, created_at, choices}. Origin phải nằm trong danh sách origin của site (gọi từ trình duyệt). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

Ghi đồng ý: 30 lượt/phút theo site+IP, thân ≤ 8 KB; gói 100.000 lượt/tháng (429 monthly_quota_reached). Nginx giới hạn burst trên /v1/open/.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
