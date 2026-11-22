---
permalink: /
title: "Shao-Kang Hsia"
author_profile: true
redirect_from:
  - /about/
  - /about.html
# Add an /images/... path and/or a YouTube video ID to each project when ready.
selected_projects:
  - title: ARify
    venue: CHI 2026
    description: Converts narrated instructional videos into spatially anchored AR tutorials.
    tags: [AR, Instructional Video]
    paper_url: https://doi.org/10.1145/3772318.3790715
    image:
    youtube_id:
  - title: agentAR
    venue: UIST 2025
    description: Uses a tool-augmented language-model agent to create AR applications from natural-language instructions.
    tags: [AR, Authoring, LLM Agents]
    paper_url: https://doi.org/10.1145/3746059.3747676
    image:
    youtube_id:
  - title: SOUND
    venue: Submitted to CHI 2027
    description: Combines machine audio and video to retrieve diagnostic cases and identify likely faulty components.
    tags: [Multimodal AI, Diagnosis]
    image:
    youtube_id:
---

I am a PhD student in Mechanical Engineering at **Purdue University**, working in the C-Design Lab. My research explores how AI agents can understand physical-world tasks and provide useful, situated assistance. I build systems that bring together large language and vision-language models, computer vision, audio understanding, retrieval, and augmented reality.

My recent work includes tools for creating augmented reality tutorials from instructional video, AI-assisted AR authoring, and multimodal diagnosis of everyday machines. Previously, I studied electrical engineering at National Taiwan University and mechanical engineering at National Tsing Hua University.

[Explore my research](/research/) · [Read my publications](/publications/) · [Download my CV](/files/Shao-Kang_Hsia_CV.pdf)

## Research interests

- **AI agents for physical-world tasks:** planning and tool use grounded in multimodal observations and user feedback.
- **Multimodal learning:** combining video, audio, computer vision, and retrieved knowledge to understand real-world situations.
- **Augmented reality and human–AI interaction:** turning AI-generated guidance into spatial, actionable experiences.

## Selected Projects

<div class="selected-projects">
{% for project in page.selected_projects %}
  <article class="selected-project">
    <div class="selected-project__media">
      {% if project.image %}
        <img src="{{ project.image | relative_url | escape }}" alt="{{ project.title | escape }} project preview" loading="lazy">
      {% elsif project.youtube_id %}
        <iframe src="https://www.youtube-nocookie.com/embed/{{ project.youtube_id | escape }}" title="{{ project.title | escape }} video" loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
      {% else %}
        <span class="selected-project__placeholder" aria-hidden="true">{{ project.title | escape }}</span>
      {% endif %}
    </div>
    <div class="selected-project__body">
      <h3>{{ project.title | escape }}</h3>
      <p class="selected-project__venue">{{ project.venue | escape }}</p>
      <p class="selected-project__description">{{ project.description | escape }}</p>
      <div class="selected-project__footer">
        {% if project.tags %}
          <div class="selected-project__tags" aria-label="Project topics">
            {% for tag in project.tags %}<span>#{{ tag | escape }}</span>{% endfor %}
          </div>
        {% endif %}
        {% if project.youtube_id or project.paper_url %}
          <div class="selected-project__links">
            {% if project.youtube_id %}<a class="selected-project__video" href="https://www.youtube.com/watch?v={{ project.youtube_id | escape }}" target="_blank" rel="noopener noreferrer">▶ Video</a>{% endif %}
            {% if project.paper_url %}<a class="selected-project__paper" href="{{ project.paper_url | escape }}" target="_blank" rel="noopener noreferrer">Full Paper</a>{% endif %}
          </div>
        {% endif %}
      </div>
    </div>
  </article>
{% endfor %}
</div>

## Contact

I am based in West Lafayette, Indiana. Reach me at [shaokanghsia0910@gmail.com](mailto:shaokanghsia0910@gmail.com) or find my work on [Google Scholar](https://scholar.google.com/citations?user=mdfH3FsAAAAJ).
