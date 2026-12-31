# trinhhung1095.github.io — Trịnh Văn Hùng

Personal knowledge blog (“Sổ tay số” / digital notebook) built with Jekyll and the Chirpy theme, hosted on GitHub Pages.

- Website: https://trinhhung1095.github.io
- Repository: https://github.com/trinhhung1095/trinhhung1095.github.io
- Main interface: Vietnamese (vi-VN)
- English section: /en/
- Theme: [Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy)

## Topics

Posts use one of four categories, each with a landing page under `topics/`:

| Category | Landing page |
| --- | --- |
| Công nghệ & AI | `/topics/cong-nghe-ai/` |
| Sáng tạo nội dung | `/topics/sang-tao-noi-dung/` |
| Phát triển bản thân | `/topics/phat-trien-ban-than/` |
| Kiến thức & cuộc sống | `/topics/kien-thuc-cuoc-song/` |

English editions use the corresponding English category (e.g. `Knowledge & Life`) and `lang: en`.

## Writing a post

Create a Markdown file in `_posts/` using the filename format:

`YYYY-MM-DD-post-title.md`

Template front matter:

```yaml
---
layout: post
title: "Tiêu đề bài viết"
date: 2026-12-31 09:00:00 +0800
categories: [Công nghệ & AI]
tags: [ai, cong-cu]
description: "Một đến hai câu mô tả bài viết, dùng cho SEO và thẻ bài ở trang chủ."
pin: false
image:
  path: /assets/img/covers/ten-anh-bia.svg
  alt: "Mô tả ngắn cho ảnh bìa"
---
```

Notes:

- Always set `description` and a cover `image` so homepage cards and social shares look right.
- Set `pin: true` only for featured posts shown in “Bài viết nổi bật” on the homepage.
- For an English edition, create a separate post, add `lang: en`, and link the two editions to each other in the body.
- Post URLs follow `/posts/:title/`, where `:title` comes from the filename slug — renaming a file changes its URL.

## Deployment

Every push to `main` triggers the GitHub Actions workflow in `.github/workflows/pages-deploy.yml`, which builds the site, checks internal links with html-proofer, and deploys to GitHub Pages. Pull requests against `main` run the same build and link check without deploying. In repository Settings → Pages, select **GitHub Actions** as the build and deployment source.

## Local preview

```bash
bundle install
bundle exec jekyll serve
```
