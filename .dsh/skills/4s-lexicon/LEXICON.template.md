# Mẫu `LEXICON.md`

Sao nguyên khối dưới đây vào `LEXICON.md` ở gốc repo, xoá dòng ví dụ khi đã điền thật.
Luật và cách điền: `SKILL.md` cùng thư mục.

```markdown
# LEXICON — Từ điển dự án <tên>

> Đọc file này TRƯỚC khi viết code. Gặp từ chưa có → thêm vào đây trước, code sau.
> Một từ = một nghĩa, một khái niệm = một từ. Không cần biết code vẫn đọc hiểu file này.
> Cập nhật lần cuối: <YYYY-MM-DD>, bởi <tên>.

## 1. Cách đọc file này (60 giây)

Bạn đến với cái gì thì đọc phần đó — không đọc tuần tự:

| Bạn đến với | Đọc |
|:---|:---|
| một từ ("đơn hàng" là gì) | mục 2 — **Nghĩa**, **Ví dụ**, **KHÔNG phải** |
| một việc cần sửa | mục 4 — bảng việc |
| một file đang mở | mục 4 — tên file chứa tên việc |
| một triệu chứng ("bấm Lưu thì đơn mất") | mục 4 — cột **Vào từ đâu** |
| một file được phép import gì | mục 3 |
| nên gọi một thứ bằng từ nào | **Tránh dùng** trong mục 2 |
| không đồng ý với một nghĩa | **Chủ** trong mục 2, rồi mục 6 |
| biết nghĩa này do ai chốt, khi nào | mục 6 |

Mục 6 là lịch sử. Không sửa dòng cũ, chỉ thêm dòng mới.

## 2. Từ vựng lõi (dùng ở mọi nơi)

### Đơn hàng (`order`)
- **Nghĩa:** một lần khách đặt mua, gồm nhiều món, có một mã để tra cứu và một trạng thái.
- **Ví dụ:** khách mua 2 bao gạo và 1 chai nước trong cùng một lần bấm "Đặt hàng" — đó là
  **một** đơn hàng, không phải ba.
- **KHÔNG phải:** không phải một món bên trong đơn (đó là `order_item`); không phải giỏ hàng
  khách đang chọn dở rồi bỏ đi (đó là `cart`).
- **Tránh dùng:** đừng gọi là "purchase", "transaction", "bill" — ba từ này còn dùng cho việc khác.
- **Nơi ở:** bảng `orders`, `src/features/orders/`.
- **Chủ:** <tên>, <YYYY-MM-DD>.

## 3. Tầng kiến trúc (tên thật của dự án)

Một dòng cho mỗi tầng **có thật**. Tầng dự án không có thì ghi `không có` — ghi ra để không ai tự
tạo nó. Cột **File mẫu** phải là file thật đang chạy: người mới nhìn một lần là hiểu tầng đó trông
thế nào.

| Tầng 4S | Tên trong dự án | Thư mục | Được import | File mẫu |
|:---|:---|:---|:---|:---|
| UI | `<components>` | `<src/components>` | Controller | `<src/components/DonHang.tsx>` |
| Controller | `<handlers>` | `<src/api>` | Use Case, Infrastructure | `<src/api/luu_don.js>` |
| Use Case | `<services>` | `<src/services>` | Entity | `<src/services/tinh_tien.js>` |
| Entity | `<domain>` | `<src/domain>` | không gì cả | `<src/domain/don_hang.js>` |
| Infrastructure | `<adapters>` | `<src/db>` | Entity | `<src/db/don_hang.js>` |

**Chiều cấm:** tầng trong không import tầng ngoài. Sai chiều là `S3` — sửa ở chỗ gọi, không sửa ở
chỗ bị gọi.

**Entry point không phải tầng mới:** job nền, CLI, event, webhook đều là Controller. Chúng ghi ở
cột **Vào từ đâu** của mục 4, không thêm dòng vào bảng này.

## 4. Bản đồ việc → nơi ở (nối `S2`)

Tên file chính = tên việc, bỏ dấu, gạch dưới: `thêm thiết bị` → `them_thiet_bi.js`. Nhờ vậy tra
chiều nào cũng được: việc → file đọc bảng, file → việc đọc tên file. File cũ không theo quy ước
thì tra thẳng cột **File chính**.

### 4.1 Bảng việc

| Việc | Vào từ đâu | File chính | Gọi tiếp | Test |
|:---|:---|:---|:---|:---|
| thêm thiết bị | nút "Thêm" · `POST /devices` | `src/features/devices/them_thiet_bi.js` | `kiem_quyen` → `ghi_thiet_bi` | `them_thiet_bi.test.js` |
| kiểm quyền | (nội bộ) | `src/features/quyen/kiem_quyen.js` | — | `kiem_quyen.test.js` |
| ghi thiết bị | (nội bộ) | `src/features/devices/ghi_thiet_bi.js` | — | `ghi_thiet_bi.test.js` |

- **Vào từ đâu:** thứ người dùng thật sự chạm — nút, route, cron, event, CLI. Nội bộ thì ghi
  `(nội bộ)`. Đây là cột lần từ một triệu chứng ra code.
- **File chính:** đúng một file. Cần hai file chính là việc bị rải — tách việc hoặc gộp file, đừng
  ghi thêm dòng.
- **Gọi tiếp:** tên việc khác trong bảng này, đi một chiều, không vòng. Hết dãy thì ghi `—`.
- **Ai gọi việc này:** grep tên việc trong cột **Gọi tiếp**. Cột ngược lại suy ra được, không ghi
  thêm cột thứ sáu.
- **Test:** file kiểm của chính việc đó. Chưa có thì ghi `chưa có` — đó là nợ thật, không giấu.

**Luồng** = đi theo cột **Gọi tiếp** từ một dòng có **Vào từ đâu** cho tới khi gặp `—`. Không vẽ
sơ đồ riêng: sơ đồ thứ hai là bản sao thứ hai của cùng một sự thật.

### 4.2 Khi bảng vượt ~30 dòng: tách theo miền

Giữ ở đây **mục lục miền**; từ vựng và bảng việc của từng miền nằm ở file riêng. Dưới 30 dòng thì
để nguyên một bảng — tách sớm chỉ tạo thêm chỗ phải cập nhật.

| Miền | Thư mục | Số việc | File |
|:---|:---|:---|:---|
| thiết bị | `src/features/devices/` | 12 | `LEXICON.devices.md` |
| đơn hàng | `src/features/orders/` | 18 | `LEXICON.orders.md` |

## 5. Từ bị CẤM dùng
| Không dùng | Dùng thay bằng | Vì sao |
|:---|:---|:---|
| `data`, `info`, `temp`, `utils`, `common` | tên đúng việc | không nói được nó là gì |

## 6. Quyết định nghĩa (bất biến, có ngày)
| Ngày | Từ | Chốt nghĩa | Chủ | Lý do |
|:---|:---|:---|:---|:---|

## 7. Đơn vị và định dạng
| Nhóm | Quy ước |
|:---|:---|
| Thời gian | <lưu UTC hay giờ địa phương, định dạng, ai đổi múi giờ> |
| Tiền | <đơn vị nhỏ nhất, làm tròn kiểu gì> |
| Đại lượng đo | <đơn vị SI, độ chính xác> |
```

File này **chỉ chứa sự thật đang đúng**: nghĩa của từ, tên tầng thật, việc nằm ở file nào. Việc
đang làm dở, câu hỏi chờ chốt, kế hoạch, TODO: ghi ở `KE_HOACH.md` cùng cấp, không ghi vào đây.
