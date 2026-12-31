---
layout: page
title: Phát triển bản thân
permalink: /topics/phat-trien-ban-than/
---

Tư duy, kỷ luật, thói quen và triết học sống — những điều tôi đang học, đang thực hành và muốn ghi lại để tự nhắc mình.

{% assign topic_posts = site.posts | where_exp: "post", "post.categories contains 'Phát triển bản thân'" | sort: "date" | reverse %}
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
<p class="empty-note">Bài viết đầu tiên của chủ đề này đang được chuẩn bị. Trong lúc chờ, bạn có thể xem <a href="{{ '/about/' | relative_url }}">trang Giới thiệu</a> hoặc <a href="{{ '/archives/' | relative_url }}">toàn bộ bài viết</a>.</p>
{% endif %}
