---
layout: page
permalink: /publications/
title: publications
description: Papers by year, with short summaries and links to published versions, conference records, and preprints.
nav: true
nav_order: 2
paper_cards: true
---

{% publication_years -f papers %}

<p class="publication-count">
  <strong>{% bibliography_count -f papers %} papers</strong> ·
  {% bibliography_count -f papers --query @*[publication_source] %} published versions ·
  {% bibliography_count -f papers --query @*[conference_url,publication_source!~.] %} conference records ·
  {% bibliography_count -f papers --query @*[publication_status=Accepted,conference_url!~.,publication_source!~.] %} awaiting a verified venue link
</p>

<nav class="paper-index paper-index--years" aria-label="Browse publications by year">
  <ul>
    {% for year in publication_years %}
      <li><a href="#year-{{ year }}">{{ year }} <i class="ti ti-arrow-down" aria-hidden="true"></i></a></li>
    {% endfor %}
  </ul>
</nav>

<div class="publications publication-list">
  {% for year in publication_years %}
  <section class="paper-group" aria-labelledby="year-{{ year }}">
    <h2 id="year-{{ year }}">{{ year }}</h2>
    {% bibliography -f papers --group_by none --query @*[year={{year}}] %}
  </section>
  {% endfor %}
</div>
