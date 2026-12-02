---
trigger: always_on
description: "严格限制图像生成子代理的出图数量，单次任务仅按用户要求的数量调用，严禁后台自动多轮重绘消耗额度。"
---

- 调用 `image-generator` 子代理生成或编辑图片时，必须严格按照用户明确要求的数量出图，**不得擅自增加张数或额外生成备选图**。
- 在传给 `image-generator` 的 Prompt 中，必须显式写入硬性约束：**每个子代理任务仅允许调用 1 次图像生成工具，严禁在后台自行多轮迭代、自动重绘或二次微调**（例如在英文提示词末尾明确加上：`HARD LIMIT: Call the image generation tool EXACTLY ONCE and output 1 image. Do NOT iterate, refine, or run a second pass.`）。
- 每次出图完成后，必须先将结果展示给用户验收；只有在用户明确要求修改或重画指定图片时，才允许再次发起生图调用。
- 对于局部改字、替换实拍原图局部（如清晰标签）、裁剪尺寸或添加简单文字标注等微调需求，优先考虑使用本地脚本/图像处理完成，避免无谓消耗 AI 出图额度。
