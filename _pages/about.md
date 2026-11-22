---
permalink: /
title: "Shao-Kang Hsia"
author_profile: true
redirect_from:
  - /about/
  - /about.html
  - /research/
# Add an /images/... path and/or a YouTube video ID to each project when ready.
selected_projects:
  - title: ARify
    full_title: Leveraging Narrated Instructional Videos to Create Augmented Reality Tutorials for Procedural Tasks
    venue: CHI 2026
    description: >-
      ARify helps non-programmers turn narrated instructional videos into spatially anchored AR tutorials. The workflow combines vision-language processing, object detection, segmentation, pose estimation, and hand tracking with a desktop editor for refining instructions and placement.
    paper_url: https://doi.org/10.1145/3772318.3790715
    image: /images/arify.png
    youtube_id: 2op8yizmJU8
  - title: agentAR
    full_title: Creating Augmented Reality Applications with Tool-Augmented LLM-Based Autonomous Agents
    venue: UIST 2025
    description: >-
      agentAR turns natural-language requests into AR applications using an LLM agent and a library of AR authoring tools. The work studies how an agent can plan and assemble applications using combinations of perception modules and AR elements.
    paper_url: https://doi.org/10.1145/3746059.3747676
    image: /images/agentar.png
    youtube_id: 2H1GS7W0g2c
---

I am a PhD student in Mechanical Engineering at **Purdue University**, working in the C-Design Lab.

My recent work includes tools for creating augmented reality tutorials from instructional video, AI-assisted AR authoring, and multimodal diagnosis of everyday machines. Previously, I studied electrical engineering at National Taiwan University and mechanical engineering at National Tsing Hua University.

[Explore my research](#research) · [Read my publications](/publications/) · [Download my CV](/files/Shao-Kang_Hsia_CV.pdf)

## Research

My research focuses on AI systems that can interpret physical-world tasks and turn multimodal evidence into useful assistance. I combine language and vision-language models with audio analysis, computer vision, retrieval, and AR interfaces.

### Research interests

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
      <p class="selected-project__full-title">{{ project.full_title | escape }}</p>
      <p class="selected-project__venue">{{ project.venue | escape }}</p>
      <p class="selected-project__description">{{ project.description | escape }}</p>
      <div class="selected-project__footer">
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
