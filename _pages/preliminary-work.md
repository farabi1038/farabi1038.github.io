---
layout: page
permalink: /preliminary-work/
title: preliminary work
description: Working papers in development, with short summaries and public drafts.
nav: true
nav_order: 7.5
---

{% assign papers = '' | split: '' %}
{% for topic in site.data.preliminary_work %}
{% assign papers = papers | concat: topic.papers %}
{% endfor %}
{% assign solo_papers = papers | where: 'solo', true %}

<p class="preliminary-count">
  {{ papers.size }} working papers <span class="solo-badge">{{ solo_papers.size }} solo-authored</span>
</p>

<nav class="preliminary-topics" aria-label="Browse papers by topic">
  <ul>
    {% for topic in site.data.preliminary_work %}
      <li><a href="#{{ topic.title | slugify }}">{{ topic.title }} <i class="ti ti-arrow-down" aria-hidden="true"></i></a></li>
    {% endfor %}
  </ul>
</nav>

{% for topic in site.data.preliminary_work %}

<section class="preliminary-group" aria-labelledby="{{ topic.title | slugify }}">
  <h2 id="{{ topic.title | slugify }}">{{ topic.title }}</h2>
  {% for paper in topic.papers %}
  <article class="preliminary-paper{% if paper.solo %} preliminary-paper--solo{% endif %}" aria-labelledby="{{ paper.id }}">
    <header>
      <h3 id="{{ paper.id }}">{{ paper.title | escape }}</h3>
      {% if paper.solo %}
        <p class="preliminary-byline"><span class="solo-badge">Solo-authored</span> {{ site.first_name | escape }} {{ site.last_name | escape }}</p>
      {% elsif paper.coauthors %}
        <p class="preliminary-byline">With {{ paper.coauthors | array_to_sentence_string | escape }}</p>
      {% endif %}
    </header>
    <a class="manuscript-link" href="{{ paper.url | escape }}" aria-label="Read on {{ paper.source | escape }} — {{ paper.title | escape }}">
      Read on {{ paper.source | split: ':' | first | escape }} <i class="ti ti-arrow-up-right" aria-hidden="true"></i>
    </a>
    <p class="preliminary-summary">{{ paper.summary | escape }}</p>
  </article>
  {% endfor %}
</section>
{% endfor %}
