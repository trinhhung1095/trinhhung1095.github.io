---
layout: page
title: Sáng tạo nội dung
permalink: /topics/sang-tao-noi-dung/
---

Quy trình làm video, hình ảnh và những thử nghiệm sáng tạo cùng công cụ mới — từ ý tưởng đến sản phẩm hoàn chỉnh.

{% assign topic_posts = site.posts | where_exp: "post", "post.categories contains 'Sáng tạo nội dung'" | sort: "date" | reverse %}
{% if topic_posts.size > 0 %}
<div class="topic-post-list">
  {% for post in topic_posts %}
    <a class="topic-post-item" href="{{ post.url | relative_url }}">
      <strong>{{ post.title }}</strong>
      <small>{{ post.date | date: "%d/%m/%Y" }}{% if post.description %} · {{ post.description }}{% endif %}</small>
    </a>
  {% endfor %}
</div>
{% else %}
<p class="empty-note">Bài viết đầu tiên của chủ đề này đang được chuẩn bị. Trong lúc chờ, bạn có thể xem <a href="{{ '/resources/' | relative_url }}">trang Tài nguyên</a> hoặc <a href="{{ '/archives/' | relative_url }}">toàn bộ bài viết</a>.</p>
{% endif %}
