<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
## 📚 فهرست جامع پایگاه دانش

{% assign md_pages = site.pages | where_exp: "p", "p.path contains '.md'" | sort: "path" %}
{% assign all_dirs = md_pages | map: "dir" | uniq %}

{% for d in all_dirs %}
  {% if d != "/" %}
<details class="readme-tree" open>
  <summary>📂 {{ d | split: "/" | last }}</summary>
  <ul>
    {% for p in md_pages %}
      {% if p.dir == d %}
        <li>
          <a href="{{ p.url | relative_url }}">{{ p.title | default: p.name | replace: ".md", "" }}</a>
        </li>
      {% endif %}
    {% endfor %}
  </ul>
</details>
  {% endif %}
{% endfor %}
