---
title: English
icon: fas fa-language
order: 5
permalink: /en/
---

# Welcome — I'm Trinh Van Hung

This is my personal knowledge blog: a place to document what I learn, share practical ideas, and reflect on the experiences that shape my work and life.

I started keeping these notes to make learning useful beyond the moment — by organizing ideas, testing them in real projects, and sharing what I discover.

## Topics

- **Technology & AI:** software, artificial intelligence, useful tools, and practical tutorials.
- **Content Creation:** video workflows, creator tools, and experiments.
- **Personal Growth:** mindset, discipline, habits, and philosophy.
- **Knowledge & Life:** research notes, useful discoveries, and personal experiences.

## Latest English posts

{% assign english_posts = site.posts | where: "lang", "en" | sort: "date" | reverse %}
{% if english_posts.size > 0 %}
{% for post in english_posts limit: 10 %}
- [{{ post.title }}]({{ post.url | relative_url }}) — {{ post.date | date: "%b %d, %Y" }}
{% endfor %}
{% else %}
English articles will appear here as they are published.
{% endif %}

## Explore

- [About me]({{ '/about/' | relative_url }})
- [Browse all posts]({{ '/archives/' | relative_url }})

*New English articles will be published here as they become available.*
