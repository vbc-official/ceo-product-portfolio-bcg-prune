# Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-product-portfolio-bcg-prune` | **Giấy phép:** MIT

Phân loại toàn bộ danh mục sản phẩm/dịch vụ/đơn vị kinh doanh theo Ma trận BCG (Stars, Cash Cows, Question Marks, Dogs) kết hợp phân tích biên lợi nhuận thực, từ đó ra quyết định dồn vốn cho mảng ngôi sao và cắt bỏ mảng 'chó mực' gây chảy máu nguồn lực.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Công ty kinh doanh quá nhiều dòng sản phẩm/SKU hoặc nhiều mảng dịch vụ dàn trải, dẫn đến tồn kho cao và đội ngũ mất tập trung.
- Doanh thu tổng thể có vẻ lớn nhưng lợi nhuận ròng thấp vì một số mảng lỗ đang ăn mòn lợi nhuận của mảng chủ lực.
- CEO cần tái phân bổ ngân sách CAPEX và Marketing trước thềm năm tài chính mới.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-product-portfolio-bcg-prune` để thực hiện: Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Ma trận tăng trưởng - thị phần BCG (Boston Consulting Group Growth-Share Matrix).
- Phân tích Pareto 80/20 và kế toán quản trị theo biên đóng góp (Contribution Margin by SKU/BU).
- Nguyên tắc phân bổ vốn chiến lược (Capital Allocation) của doanh nghiệp đa sản phẩm.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Doanh thu & Biên lợi nhuận từng SKU/Mảng** | Doanh thu, giá vốn, chi phí bán hàng/marketing trực tiếp và lợi nhuận ròng từng dòng sản phẩm trong 12-24 tháng. |
| **Tốc độ tăng trưởng thị trường từng mảng** | Mức tăng trưởng nhu cầu thị trường của từng nhóm sản phẩm/ngành hàng. |
| **Thị phần tương đối hoặc Vị thế cạnh tranh** | So sánh doanh số/thị phần của công ty với đối thủ dẫn đầu trong từng mảng. |
| **Vốn lưu động & Nguồn lực bị chiếm dụng** | Giá trị tồn kho, công nợ và thời gian của đội ngũ đang bị chôn vào từng mảng. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Doanh thu & Biên lợi nhuận từng SKU/Mảng": "<Doanh thu, giá vốn, chi phí bán hàng/marketing t>",
  "Tốc độ tăng trưởng thị trường từng mảng": "<Mức tăng trưởng nhu cầu thị trường của từng nhóm>",
  "Thị phần tương đối hoặc Vị thế cạnh tranh": "<So sánh doanh số/thị phần của công ty với đối th>",
  "Vốn lưu động & Nguồn lực bị chiếm dụng": "<Giá trị tồn kho, công nợ và thời gian của đội ng>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Tính toán lợi nhuận thực và Vốn bị chiếm dụng theo từng mảng/SKU
  - Phân bổ đầy đủ chi phí trực tiếp (giá vốn, ads, hoa hồng, vận hành, lưu kho, chi phí cơ hội vốn) cho từng sản phẩm/mảng kinh doanh để lộ ra lợi nhuận thực.
  - Áp dụng quy tắc 80/20 để xem nhóm sản phẩm nào đang tạo ra 80% lợi nhuận gộp và nhóm nào đang chiếm dụng 80% tồn kho/khiếu nại.

### Bước 2: Phân loại danh mục lên Ma trận BCG 4 ô
  - Vẽ biểu đồ 2 trục: Trục tung là Tốc độ tăng trưởng thị trường, Trục hoành là Thị phần tương đối (hoặc Vị thế cạnh tranh), kích thước bong bóng là Doanh thu/Lợi nhuận.
  - Xếp từng sản phẩm/mảng vào 4 ô: Cash Cows (Tăng trưởng thấp, Thị phần cao - máy in tiền), Stars (Tăng trưởng cao, Thị phần cao - tương lai), Question Marks (Tăng trưởng cao, Thị phần thấp - cần thử nghiệm/chọn lọc), Dogs (Tăng trưởng thấp, Thị phần thấp - kém hiệu quả).

### Bước 3: Hoạch định chiến lược phân bổ vốn cho từng ô
  - Cash Cows: Tối ưu hóa chi phí vận hành để vắt tối đa dòng tiền tự do, không đầu tư mở rộng ồ ạt.
  - Stars: Dùng dòng tiền từ Cash Cows tái đầu tư mạnh mẽ vào Stars để giữ vững ngôi đầu khi thị trường tăng trưởng.
  - Question Marks: Chọn lọc tối đa 1-2 mảng có khả năng thành Stars để đầu tư có điều kiện (stage-gate); số còn lại chuyển sang cắt bỏ.

### Bước 4: Lập kế hoạch cắt bỏ hoặc thoái vốn nhóm Dogs (Pruning Plan)
  - Kiểm tra xem sản phẩm nhóm Dogs có đóng vai trò 'sản phẩm mồi' (Loss Leader) kéo khách cho sản phẩm chính hay không; nếu không, đưa vào danh sách ngừng kinh doanh.
  - Thiết kế lộ trình xả hàng tồn kho, thông báo chuyển đổi cho khách hàng cũ sang sản phẩm thay thế và chấm dứt hợp đồng nhà cung cấp liên quan.

### Bước 5: Đo lường kết quả tái phân bổ nguồn lực sau 1 quý
  - Theo dõi sự cải thiện của Biên lợi nhuận gộp, Vòng quay vốn lưu động và năng suất đội ngũ Sales sau khi danh mục được tinh gọn.
  - Thực hiện rà soát danh mục BCG định kỳ mỗi năm một lần.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Luồng tiền chuẩn của BCG: Dòng tiền thặng dư từ Cash Cows -> Tài trợ cho Stars và 1-2 Question Marks chọn lọc -> Tuyệt đối không bơm thêm vốn vào Dogs.
- Quy tắc giữ sản phẩm biên thấp: Chỉ giữ một sản phẩm/dịch vụ nhóm Dogs nếu chứng minh được bằng dữ liệu rằng nó kéo theo tỷ lệ mua kèm (Attach Rate) sản phẩm lãi cao >= 30%.
- Nguyên tắc Pruning: Cắt giảm 20-30% SKU đuôi dài (Long-tail) kém hiệu quả nhất thường giúp giải phóng 15-25% vốn lưu động mà hầu như không giảm lợi nhuận.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Giữ lại sản phẩm nhóm Dogs vì tình cảm ('đứa con tinh thần đầu tiên của CEO') dù đã lỗ liên tục 2-3 năm.
- [!] Chỉ nhìn doanh thu mà không trừ chi phí lưu kho, bảo hành, thời gian hỗ trợ khách hàng khi đánh giá lợi nhuận sản phẩm.
- [!] Đầu tư dàn trải vào quá nhiều Question Marks cùng lúc khiến không có mảng nào đủ lực vươn lên thành Stars.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân tích Biên đóng góp & Vốn chiếm dụng theo từng dòng sản phẩm/mảng (SKU/BU P&L).
- [ ] Biểu đồ Ma trận BCG phân loại toàn bộ danh mục sản phẩm hiện hữu.
- [ ] Kế hoạch phân bổ vốn đầu tư cho nhóm Stars & Question Marks.
- [ ] Lộ trình ngừng kinh doanh/xả tồn kho/chuyển đổi khách hàng cho nhóm Dogs.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-product-portfolio-bcg-prune.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-product-portfolio-bcg-prune` (Windows) hoặc `~/.gemini/config/plugins/ceo-product-portfolio-bcg-prune` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-product-portfolio-bcg-prune/` vào `.agents/skills/ceo-product-portfolio-bcg-prune` hoặc `.claude/skills/ceo-product-portfolio-bcg-prune`.

### Cấu trúc tệp trong Repository
```text
ceo-product-portfolio-bcg-prune/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-product-portfolio-bcg-prune/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
