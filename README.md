# trinhhung1095.github.io — Trịnh Văn Hùng

Personal knowledge blog built with Jekyll and the Chirpy theme, hosted on GitHub Pages.

- Website: https://trinhhung1095.github.io
- Repository: https://github.com/trinhhung1095/trinhhung1095.github.io
- Main interface: Vietnamese (vi-VN)
- English section: /en/
- Theme: [Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy)

## Writing a post

Create a Markdown file in `_posts/` using the filename format:

`YYYY-MM-DD-post-title.md`

Example front matter:

```yaml
---
title: "Tiêu đề bài viết"
date: 2026-11-29 09:00:00 +0800
categories: [technology]
tags: [jekyll, tutorial]
---
```

For an English edition, create a separate post and add `lang: en` to its front matter.

## Deployment

Every push to `main` triggers the GitHub Actions workflow in `.github/workflows/pages-deploy.yml`. In repository Settings → Pages, select **GitHub Actions** as the build and deployment source.

## Local preview

```bash
bundle install
bundle exec jekyll serve
```
