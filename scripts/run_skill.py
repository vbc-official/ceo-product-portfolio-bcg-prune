#!/usr/bin/env python3
"""Python runner and input validator for ceo-product-portfolio-bcg-prune."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "494",
  "slug": "ceo-product-portfolio-bcg-prune",
  "title": "Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả",
  "description": "Phân loại toàn bộ danh mục sản phẩm/dịch vụ/đơn vị kinh doanh theo Ma trận BCG (Stars, Cash Cows, Question Marks, Dogs) kết hợp phân tích biên lợi nhuận thực, từ đó ra quyết định dồn vốn cho mảng ngôi sao và cắt bỏ mảng 'chó mực' gây chảy máu nguồn lực.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Doanh thu & Biên lợi nhuận từng SKU/Mảng",
      "detail": "Doanh thu, giá vốn, chi phí bán hàng/marketing trực tiếp và lợi nhuận ròng từng dòng sản phẩm trong 12-24 tháng."
    },
    {
      "field": "Tốc độ tăng trưởng thị trường từng mảng",
      "detail": "Mức tăng trưởng nhu cầu thị trường của từng nhóm sản phẩm/ngành hàng."
    },
    {
      "field": "Thị phần tương đối hoặc Vị thế cạnh tranh",
      "detail": "So sánh doanh số/thị phần của công ty với đối thủ dẫn đầu trong từng mảng."
    },
    {
      "field": "Vốn lưu động & Nguồn lực bị chiếm dụng",
      "detail": "Giá trị tồn kho, công nợ và thời gian của đội ngũ đang bị chôn vào từng mảng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Tính toán lợi nhuận thực và Vốn bị chiếm dụng theo từng mảng/SKU",
      "actions": [
        "Phân bổ đầy đủ chi phí trực tiếp (giá vốn, ads, hoa hồng, vận hành, lưu kho, chi phí cơ hội vốn) cho từng sản phẩm/mảng kinh doanh để lộ ra lợi nhuận thực.",
        "Áp dụng quy tắc 80/20 để xem nhóm sản phẩm nào đang tạo ra 80% lợi nhuận gộp và nhóm nào đang chiếm dụng 80% tồn kho/khiếu nại."
      ]
    },
    {
      "stepTitle": "Phân loại danh mục lên Ma trận BCG 4 ô",
      "actions": [
        "Vẽ biểu đồ 2 trục: Trục tung là Tốc độ tăng trưởng thị trường, Trục hoành là Thị phần tương đối (hoặc Vị thế cạnh tranh), kích thước bong bóng là Doanh thu/Lợi nhuận.",
        "Xếp từng sản phẩm/mảng vào 4 ô: Cash Cows (Tăng trưởng thấp, Thị phần cao - máy in tiền), Stars (Tăng trưởng cao, Thị phần cao - tương lai), Question Marks (Tăng trưởng cao, Thị phần thấp - cần thử nghiệm/chọn lọc), Dogs (Tăng trưởng thấp, Thị phần thấp - kém hiệu quả)."
      ]
    },
    {
      "stepTitle": "Hoạch định chiến lược phân bổ vốn cho từng ô",
      "actions": [
        "Cash Cows: Tối ưu hóa chi phí vận hành để vắt tối đa dòng tiền tự do, không đầu tư mở rộng ồ ạt.",
        "Stars: Dùng dòng tiền từ Cash Cows tái đầu tư mạnh mẽ vào Stars để giữ vững ngôi đầu khi thị trường tăng trưởng.",
        "Question Marks: Chọn lọc tối đa 1-2 mảng có khả năng thành Stars để đầu tư có điều kiện (stage-gate); số còn lại chuyển sang cắt bỏ."
      ]
    },
    {
      "stepTitle": "Lập kế hoạch cắt bỏ hoặc thoái vốn nhóm Dogs (Pruning Plan)",
      "actions": [
        "Kiểm tra xem sản phẩm nhóm Dogs có đóng vai trò 'sản phẩm mồi' (Loss Leader) kéo khách cho sản phẩm chính hay không; nếu không, đưa vào danh sách ngừng kinh doanh.",
        "Thiết kế lộ trình xả hàng tồn kho, thông báo chuyển đổi cho khách hàng cũ sang sản phẩm thay thế và chấm dứt hợp đồng nhà cung cấp liên quan."
      ]
    },
    {
      "stepTitle": "Đo lường kết quả tái phân bổ nguồn lực sau 1 quý",
      "actions": [
        "Theo dõi sự cải thiện của Biên lợi nhuận gộp, Vòng quay vốn lưu động và năng suất đội ngũ Sales sau khi danh mục được tinh gọn.",
        "Thực hiện rà soát danh mục BCG định kỳ mỗi năm một lần."
      ]
    }
  ],
  "rules": [
    "Luồng tiền chuẩn của BCG: Dòng tiền thặng dư từ Cash Cows -> Tài trợ cho Stars và 1-2 Question Marks chọn lọc -> Tuyệt đối không bơm thêm vốn vào Dogs.",
    "Quy tắc giữ sản phẩm biên thấp: Chỉ giữ một sản phẩm/dịch vụ nhóm Dogs nếu chứng minh được bằng dữ liệu rằng nó kéo theo tỷ lệ mua kèm (Attach Rate) sản phẩm lãi cao >= 30%.",
    "Nguyên tắc Pruning: Cắt giảm 20-30% SKU đuôi dài (Long-tail) kém hiệu quả nhất thường giúp giải phóng 15-25% vốn lưu động mà hầu như không giảm lợi nhuận."
  ],
  "pitfalls": [
    "Giữ lại sản phẩm nhóm Dogs vì tình cảm ('đứa con tinh thần đầu tiên của CEO') dù đã lỗ liên tục 2-3 năm.",
    "Chỉ nhìn doanh thu mà không trừ chi phí lưu kho, bảo hành, thời gian hỗ trợ khách hàng khi đánh giá lợi nhuận sản phẩm.",
    "Đầu tư dàn trải vào quá nhiều Question Marks cùng lúc khiến không có mảng nào đủ lực vươn lên thành Stars."
  ],
  "checklist": [
    "Bảng phân tích Biên đóng góp & Vốn chiếm dụng theo từng dòng sản phẩm/mảng (SKU/BU P&L).",
    "Biểu đồ Ma trận BCG phân loại toàn bộ danh mục sản phẩm hiện hữu.",
    "Kế hoạch phân bổ vốn đầu tư cho nhóm Stars & Question Marks.",
    "Lộ trình ngừng kinh doanh/xả tồn kho/chuyển đổi khách hàng cho nhóm Dogs."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
