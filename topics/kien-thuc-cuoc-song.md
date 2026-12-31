---
layout: page
title: Kiến thức & cuộc sống
permalink: /topics/kien-thuc-cuoc-song/
---

Những điều thú vị được tìm hiểu, trải nghiệm và muốn lưu lại — từ kiến thức đời thường đến những khoảnh khắc đáng nhớ.

{% assign topic_posts = site.posts | where_exp: "post", "post.categories contains 'Kiến thức & cuộc sống'" | sort: "date" | reverse %}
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
<p class="empty-note">Bài viết đầu tiên của chủ đề này đang được chuẩn bị. Trong lúc chờ, bạn có thể xem <a href="{{ '/archives/' | relative_url }}">toàn bộ bài viết</a>.</p>
{% endif %}
