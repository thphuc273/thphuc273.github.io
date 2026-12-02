# phucnguyenai.com

Portfolio (`index.html`) + blog Markdown, build tự động bằng GitHub Pages (Jekyll).

## Viết bài mới

```bash
scripts/new-post.sh "Tiêu đề bài viết"
# → tạo _posts/YYYY-MM-DD-tieu-de-bai-viet.md
```

Hoặc tự tạo file `_posts/YYYY-MM-DD-slug.md`. URL bài viết: `/blog/slug/`.

Front matter:

```yaml
---
title: 'Tiêu đề bài viết'
description: "Một câu tóm tắt — hiện ở danh sách blog và thẻ SEO"
tags: [ocr, llm]
cover: /assets/blog/ten-anh.png   # tuỳ chọn
---
```

Nội dung bên dưới viết bằng Markdown (GFM): heading, bảng, code block có syntax highlight (` ```python `), blockquote, ảnh.

## Ảnh

Đặt ảnh trong `assets/blog/` rồi chèn:

```markdown
![Mô tả ảnh](/assets/blog/ten-anh.png)
```

## Bản nháp

Bài chưa muốn đăng để trong `_drafts/` (không cần ngày trong tên file). Mẫu: `_drafts/post-template.md`.
Khi xong, chuyển sang `_posts/` và thêm ngày vào tên file.

## Xem trước trên máy

Cần Docker:

```bash
scripts/serve-local-preview.sh
# mở http://localhost:4000/blog/ — tự reload khi lưu file, có hiện cả bản nháp
```

## Đăng bài

```bash
git add _posts assets/blog
git commit -m "post: tiêu đề bài viết"
git push
```

GitHub Pages build trong ~1 phút. RSS: `/blog/feed.xml`.
