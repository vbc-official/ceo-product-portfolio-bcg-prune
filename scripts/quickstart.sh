#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="494"
SKILL_SLUG="ceo-product-portfolio-bcg-prune"
REPO_URL="https://github.com/vbc-official/ceo-product-portfolio-bcg-prune.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Doanh thu & Biên lợi nhuận từng SKU/Mảng" "Doanh thu, giá vốn, chi phí bán hàng/marketing trực tiếp và lợi nhuận ròng từng dòng sản phẩm trong 12-24 tháng."
  printf '  - %s: %s\n' "Tốc độ tăng trưởng thị trường từng mảng" "Mức tăng trưởng nhu cầu thị trường của từng nhóm sản phẩm/ngành hàng."
  printf '  - %s: %s\n' "Thị phần tương đối hoặc Vị thế cạnh tranh" "So sánh doanh số/thị phần của công ty với đối thủ dẫn đầu trong từng mảng."
  printf '  - %s: %s\n' "Vốn lưu động & Nguồn lực bị chiếm dụng" "Giá trị tồn kho, công nợ và thời gian của đội ngũ đang bị chôn vào từng mảng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng phân tích Biên đóng góp & Vốn chiếm dụng theo từng dòng sản phẩm/mảng (SKU/BU P&L)."
  printf '%s\n' "2. [ ] Biểu đồ Ma trận BCG phân loại toàn bộ danh mục sản phẩm hiện hữu."
  printf '%s\n' "3. [ ] Kế hoạch phân bổ vốn đầu tư cho nhóm Stars & Question Marks."
  printf '%s\n' "4. [ ] Lộ trình ngừng kinh doanh/xả tồn kho/chuyển đổi khách hàng cho nhóm Dogs."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Tính toán lợi nhuận thực và Vốn bị chiếm dụng theo từng mảng/SKU"
  printf '   - %s\n' "Phân bổ đầy đủ chi phí trực tiếp (giá vốn, ads, hoa hồng, vận hành, lưu kho, chi phí cơ hội vốn) cho từng sản phẩm/mảng kinh doanh để lộ ra lợi nhuận thực."
  printf '   - %s\n' "Áp dụng quy tắc 80/20 để xem nhóm sản phẩm nào đang tạo ra 80% lợi nhuận gộp và nhóm nào đang chiếm dụng 80% tồn kho/khiếu nại."
  printf '%s\n' "2. Phân loại danh mục lên Ma trận BCG 4 ô"
  printf '   - %s\n' "Vẽ biểu đồ 2 trục: Trục tung là Tốc độ tăng trưởng thị trường, Trục hoành là Thị phần tương đối (hoặc Vị thế cạnh tranh), kích thước bong bóng là Doanh thu/Lợi nhuận."
  printf '   - %s\n' "Xếp từng sản phẩm/mảng vào 4 ô: Cash Cows (Tăng trưởng thấp, Thị phần cao - máy in tiền), Stars (Tăng trưởng cao, Thị phần cao - tương lai), Question Marks (Tăng trưởng cao, Thị phần thấp - cần thử nghiệm/chọn lọc), Dogs (Tăng trưởng thấp, Thị phần thấp - kém hiệu quả)."
  printf '%s\n' "3. Hoạch định chiến lược phân bổ vốn cho từng ô"
  printf '   - %s\n' "Cash Cows: Tối ưu hóa chi phí vận hành để vắt tối đa dòng tiền tự do, không đầu tư mở rộng ồ ạt."
  printf '   - %s\n' "Stars: Dùng dòng tiền từ Cash Cows tái đầu tư mạnh mẽ vào Stars để giữ vững ngôi đầu khi thị trường tăng trưởng."
  printf '   - %s\n' "Question Marks: Chọn lọc tối đa 1-2 mảng có khả năng thành Stars để đầu tư có điều kiện (stage-gate); số còn lại chuyển sang cắt bỏ."
  printf '%s\n' "4. Lập kế hoạch cắt bỏ hoặc thoái vốn nhóm Dogs (Pruning Plan)"
  printf '   - %s\n' "Kiểm tra xem sản phẩm nhóm Dogs có đóng vai trò 'sản phẩm mồi' (Loss Leader) kéo khách cho sản phẩm chính hay không; nếu không, đưa vào danh sách ngừng kinh doanh."
  printf '   - %s\n' "Thiết kế lộ trình xả hàng tồn kho, thông báo chuyển đổi cho khách hàng cũ sang sản phẩm thay thế và chấm dứt hợp đồng nhà cung cấp liên quan."
  printf '%s\n' "5. Đo lường kết quả tái phân bổ nguồn lực sau 1 quý"
  printf '   - %s\n' "Theo dõi sự cải thiện của Biên lợi nhuận gộp, Vòng quay vốn lưu động và năng suất đội ngũ Sales sau khi danh mục được tinh gọn."
  printf '   - %s\n' "Thực hiện rà soát danh mục BCG định kỳ mỗi năm một lần."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Luồng tiền chuẩn của BCG: Dòng tiền thặng dư từ Cash Cows -> Tài trợ cho Stars và 1-2 Question Marks chọn lọc -> Tuyệt đối không bơm thêm vốn vào Dogs."
  printf '  * %s\n' "Quy tắc giữ sản phẩm biên thấp: Chỉ giữ một sản phẩm/dịch vụ nhóm Dogs nếu chứng minh được bằng dữ liệu rằng nó kéo theo tỷ lệ mua kèm (Attach Rate) sản phẩm lãi cao >= 30%."
  printf '  * %s\n' "Nguyên tắc Pruning: Cắt giảm 20-30% SKU đuôi dài (Long-tail) kém hiệu quả nhất thường giúp giải phóng 15-25% vốn lưu động mà hầu như không giảm lợi nhuận."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
