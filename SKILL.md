---
name: ceo-product-portfolio-bcg-prune
description: >-
  Kích hoạt khi: Công ty kinh doanh quá nhiều dòng sản phẩm/SKU hoặc nhiều mảng dịch vụ dàn trải, dẫn đến tồn kho cao và đội ngũ mất tập trung. Phân loại toàn bộ danh mục sản phẩm/dịch vụ/đơn vị kinh doanh theo Ma trận BCG (Stars, Cash Cows, Question Marks, Dogs) kết hợp phân tích biên lợi nhuận thực, từ đó ra quyết định dồn vốn cho mảng ngôi sao và cắt bỏ mảng 'chó mực' gây chảy máu nguồn lực. Đầu ra: Bảng phân tích Biên đóng góp & Vốn chiếm dụng theo từng dòng sản phẩm/mảng (SKU/BU P&L).
---

# Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Repository:** `vbc-official/ceo-product-portfolio-bcg-prune`

## 1. Khi nào kích hoạt
- Công ty kinh doanh quá nhiều dòng sản phẩm/SKU hoặc nhiều mảng dịch vụ dàn trải, dẫn đến tồn kho cao và đội ngũ mất tập trung.
- Doanh thu tổng thể có vẻ lớn nhưng lợi nhuận ròng thấp vì một số mảng lỗ đang ăn mòn lợi nhuận của mảng chủ lực.
- CEO cần tái phân bổ ngân sách CAPEX và Marketing trước thềm năm tài chính mới.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Ma trận tăng trưởng - thị phần BCG (Boston Consulting Group Growth-Share Matrix).
- Phân tích Pareto 80/20 và kế toán quản trị theo biên đóng góp (Contribution Margin by SKU/BU).
- Nguyên tắc phân bổ vốn chiến lược (Capital Allocation) của doanh nghiệp đa sản phẩm.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Doanh thu & Biên lợi nhuận từng SKU/Mảng** | Doanh thu, giá vốn, chi phí bán hàng/marketing trực tiếp và lợi nhuận ròng từng dòng sản phẩm trong 12-24 tháng. |
| **Tốc độ tăng trưởng thị trường từng mảng** | Mức tăng trưởng nhu cầu thị trường của từng nhóm sản phẩm/ngành hàng. |
| **Thị phần tương đối hoặc Vị thế cạnh tranh** | So sánh doanh số/thị phần của công ty với đối thủ dẫn đầu trong từng mảng. |
| **Vốn lưu động & Nguồn lực bị chiếm dụng** | Giá trị tồn kho, công nợ và thời gian của đội ngũ đang bị chôn vào từng mảng. |

## 4. Quy trình thực hiện từng bước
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

## 5. Công thức & Quy tắc kiểm soát
- Luồng tiền chuẩn của BCG: Dòng tiền thặng dư từ Cash Cows -> Tài trợ cho Stars và 1-2 Question Marks chọn lọc -> Tuyệt đối không bơm thêm vốn vào Dogs.
- Quy tắc giữ sản phẩm biên thấp: Chỉ giữ một sản phẩm/dịch vụ nhóm Dogs nếu chứng minh được bằng dữ liệu rằng nó kéo theo tỷ lệ mua kèm (Attach Rate) sản phẩm lãi cao >= 30%.
- Nguyên tắc Pruning: Cắt giảm 20-30% SKU đuôi dài (Long-tail) kém hiệu quả nhất thường giúp giải phóng 15-25% vốn lưu động mà hầu như không giảm lợi nhuận.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Giữ lại sản phẩm nhóm Dogs vì tình cảm ('đứa con tinh thần đầu tiên của CEO') dù đã lỗ liên tục 2-3 năm.
- [!] Chỉ nhìn doanh thu mà không trừ chi phí lưu kho, bảo hành, thời gian hỗ trợ khách hàng khi đánh giá lợi nhuận sản phẩm.
- [!] Đầu tư dàn trải vào quá nhiều Question Marks cùng lúc khiến không có mảng nào đủ lực vươn lên thành Stars.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân tích Biên đóng góp & Vốn chiếm dụng theo từng dòng sản phẩm/mảng (SKU/BU P&L).
- [ ] Biểu đồ Ma trận BCG phân loại toàn bộ danh mục sản phẩm hiện hữu.
- [ ] Kế hoạch phân bổ vốn đầu tư cho nhóm Stars & Question Marks.
- [ ] Lộ trình ngừng kinh doanh/xả tồn kho/chuyển đổi khách hàng cho nhóm Dogs.
