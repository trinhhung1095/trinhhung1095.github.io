---
title: English
icon: fas fa-language
order: 5
permalink: /en/
---

# Welcome — I'm Trinh Van Hung

This is my personal knowledge blog: a place to document what I learn, share practical ideas, and reflect on the experiences that shape my work and life.

## Topics

- **Technology & AI:** software, AI tools, programming, and practical tutorials.
- **Content Creation:** video and image workflows, creator tools, and experiments.
- **Personal Growth:** mindset, discipline, habits, and philosophy.
- **Knowledge & Life:** research notes, useful discoveries, and personal experiences.

## English articles

{% assign english_posts = site.posts | where_exp: "post", "post.categories contains 'Knowledge & Life' or post.categories contains 'Technology & AI' or post.categories contains 'Content Creation' or post.categories contains 'Personal Growth'" | sort: "date" | reverse %}
{% if english_posts.size > 0 %}
<div class="topic-post-list">
  {% for post in english_posts %}
    <a class="topic-post-item" href="{{ post.url | relative_url }}">
      <strong>{{ post.title }}</strong>
      <small>{{ post.date | date: "%B %-d, %Y" }}{% if post.description %} · {{ post.description }}{% endif %}</small>
    </a>
  {% endfor %}
</div>
{% else %}
<p class="empty-note">English articles are on the way. In the meantime, feel free to browse the <a href="{{ '/archives/' | relative_url }}">full archive</a>.</p>
{% endif %}

## Start here

- [About me](/about/)
- [Browse all posts](/archives/)
- [Resources](/resources/)

*Most content is published in Vietnamese first, with English editions alongside whenever available.*
