---
layout: page
permalink: /current-work/
title: current work
article_class: current-manuscripts
description: Ongoing research and projects
nav: true
nav_order: 7
---

## Current Role

**Applied Scientist II at Amazon** (January 2026 - Present)  
Working on agentic bot systems.

[Browse preliminary work and preprints]({{ '/preliminary-work/' | relative_url }}){: #preprints .manuscript-link}

{% assign entries = '' | split: '' %}
{% for group in site.data.current_work %}
{% assign entries = entries | concat: group.papers %}
{% endfor %}
{% assign solo_papers = entries | where: 'solo', true %}
{% assign preprints = '' | split: '' %}
{% for topic in site.data.preliminary_work %}
{% assign preprints = preprints | concat: topic.papers %}
{% endfor %}

<p class="paper-count">{{ entries.size }} manuscripts <span class="solo-badge">{{ solo_papers.size }} solo-authored</span></p>

{% include paper-index.liquid groups=site.data.current_work label="Browse manuscripts by venue and status" %}

{% for group in site.data.current_work %}

<section class="paper-group" aria-labelledby="{{ group.title | slugify }}">
  <h2 id="{{ group.title | slugify }}">{{ group.title | escape }}</h2>
  {% for entry in group.papers %}
    {% assign paper = entry %}
    {% if entry.preprint %}
      {% assign paper = preprints | where: 'id', entry.preprint | first %}
    {% endif %}
    {% assign paper_id = paper.title | slugify | prepend: 'current-' %}
    {% include working-paper.liquid paper=paper id=paper_id links=entry.links preprint=entry.preprint %}
  {% endfor %}
</section>
{% endfor %}

---

## Upcoming Presentations

- **ICLR 2027** invited us to present a main-conference poster on recalibrating prediction sets after a model update. [Paper details]({{ '/publications/' | relative_url }}#akter2027ranktransport){: #current-statistical-rank-transport-for-efficient-conformal-recalibration-after-model-updates .preprint-news-link}

<script>
  // Move bookmarks from the former preprints section while keeping the venue links on this page.
  (() => {
    const topics = new Map([
      ['preprints', ''],
      ['learning-from-partial-observations', 'forecasting-and-optimization'],
      ['quantum-learning-and-error-correction', 'quantum-reinforcement-learning'],
      ['language-models', 'language-models'],
    ]);
    const papers = [
      {% for topic in site.data.preliminary_work %}
        {% for paper in topic.papers %}{{ paper.id | jsonify }},{% endfor %}
      {% endfor %}
    ];
    function followMovedPreprint() {
      const fragment = window.location.hash.slice(1);
      if (!topics.has(fragment) && !papers.includes(fragment)) return;
      const destination = new URL(document.getElementById('preprints').href);
      destination.hash = topics.get(fragment) ?? fragment;
      window.location.replace(destination.href);
    }
    window.addEventListener('hashchange', followMovedPreprint);
    followMovedPreprint();
  })();
</script>
