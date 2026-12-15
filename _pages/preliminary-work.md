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

<p class="paper-count">
  {{ papers.size }} working papers <span class="solo-badge">{{ solo_papers.size }} solo-authored</span>
</p>

{% include paper-index.liquid groups=site.data.preliminary_work label="Browse papers by topic" %}

{% for topic in site.data.preliminary_work %}

<section class="paper-group" aria-labelledby="{{ topic.title | slugify }}">
  <h2 id="{{ topic.title | slugify }}">{{ topic.title }}</h2>
  {% for paper in topic.papers %}
    {% include working-paper.liquid paper=paper id=paper.id %}
  {% endfor %}
</section>
{% endfor %}
