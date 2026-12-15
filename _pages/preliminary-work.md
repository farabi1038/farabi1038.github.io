---
layout: page
permalink: /preliminary-work/
title: preliminary work
description: Working papers in development, with short summaries and public drafts.
nav: true
nav_order: 7.5
_styles: |
  .preliminary-topics ul {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 0.5rem 1rem;
    list-style: none;
    padding: 0;
    margin: 0 0 2rem;
  }
  @media (min-width: 576px) {
    .preliminary-topics ul { grid-template-columns: repeat(3, minmax(0, 1fr)); }
  }
  .preliminary-topics a {
    display: block;
    height: 100%;
    padding: 0.45rem 0.7rem;
    border: 1px solid var(--global-divider-color);
    border-radius: 0.25rem;
  }
  .preliminary-group h2 {
    font-size: 1.5rem;
    font-weight: 600;
    border-bottom: 1px solid var(--global-divider-color);
    padding-bottom: 0.5rem;
    margin: 2rem 0 1rem;
  }
  .preliminary-group h3 {
    font-size: 1.15rem;
    font-weight: 600;
    line-height: 1.4;
    margin: 1.25rem 0 0.3rem;
  }
  .preliminary-byline {
    color: var(--global-text-color-light);
    font-size: 0.9rem;
    margin: 0 0 0.25rem;
  }
---

<nav class="preliminary-topics" aria-label="Browse papers by topic">
  <ul>
    {% for topic in site.data.preliminary_work %}
      <li><a href="#{{ topic.title | slugify }}">{{ topic.title }}</a></li>
    {% endfor %}
  </ul>
</nav>

{% for topic in site.data.preliminary_work %}
<section class="preliminary-group" aria-labelledby="{{ topic.title | slugify }}">
  <h2 id="{{ topic.title | slugify }}">{{ topic.title }}</h2>
  {% for paper in topic.papers %}
  <article aria-labelledby="{{ paper.id }}">
    <h3 id="{{ paper.id }}">{{ paper.title | escape }}</h3>
    {% if paper.coauthors %}
    <p class="preliminary-byline">With {{ paper.coauthors | array_to_sentence_string | escape }}</p>
    {% endif %}
    <p>{{ paper.summary | escape }} <a href="{{ paper.url | escape }}" aria-label="{{ paper.source | escape }} — {{ paper.title | escape }}">{{ paper.source | escape }}</a></p>
  </article>
  {% endfor %}
</section>
{% endfor %}
