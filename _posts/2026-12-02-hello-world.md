---
title: "Hello, world — blog đã lên sóng"
description: "Bài viết đầu tiên: blog này được viết bằng Markdown và build tự động bằng GitHub Pages."
tags: [meta, blog]
---

Chào mừng đến với blog của mình. Đây là nơi mình ghi lại những gì học được khi làm **Applied AI** cho fintech: biometrics, OCR, liveness detection, retrieval và LLM pipelines.

## Blog này hoạt động thế nào

Mỗi bài viết là một file Markdown trong thư mục `_posts/`. Push lên GitHub là GitHub Pages tự build và đăng.

> Viết bằng Markdown, push lên là xong — không cần CMS, không cần database.

## Một đoạn code mẫu

```python
import numpy as np

def cosine_similarity(a: np.ndarray, b: np.ndarray) -> float:
    """Similarity between two face embeddings."""
    return float(a @ b / (np.linalg.norm(a) * np.linalg.norm(b)))
```

## Bảng

| Cú pháp | Kết quả |
|---------|---------|
| `**đậm**` | **đậm** |
| `*nghiêng*` | *nghiêng* |
| `` `code` `` | `code` |

Hẹn gặp lại ở các bài tiếp theo.
