<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Consent API"></p>

# Showcase: SDK HiTechCloud Consent API

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Banner đồng ý cookie và biên nhận đồng ý cho website, gọi được từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-pdp-sdk-vi.pptx) · [PDF](hitechcloud-pdp-sdk-vi.pdf)

## Lựa chọn có thể xuất trình về sau

| Trước đây | Với dự án này |
| --- | --- |
| Banner chỉ lưu lựa chọn vào cookie | Lựa chọn được ghi lại kèm biên nhận toàn vẹn |
| Mục đích xử lý viết cứng trong trang | Cấu hình website lấy từ cổng quản lý |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Ba lời gọi công khai

<img src="images/features-vi.png" alt="Script banner; Cấu hình website; Ghi nhận đồng ý; Giao diện riêng; Cho cả máy chủ và di động; Không cần quản lý khoá">

## Khách truy cập lựa chọn

<img src="images/flow-vi.png" alt="Lấy cấu hình → Hiện mục đích → Ghi nhận → Giữ biên nhận">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 3 endpoint |
| Nhóm endpoint: 1 | consent |
| hitechcloud-pdp-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Tạo website hoặc trang trong cổng rồi xuất bản
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/pdp-sdk
cargo add hitechcloud-pdp

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-pdp-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Nên biết trước

- **Origin phải khớp.** Chỉ nhận đồng ý khi Origin nằm trong danh sách của website; gọi từ máy chủ phải tự gửi header này
- **Bạn vẫn là bên kiểm soát.** Phần mềm ghi lại lựa chọn; căn cứ pháp lý và nội dung là trách nhiệm của bạn
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-pdp-sdk-vi.pdf)
