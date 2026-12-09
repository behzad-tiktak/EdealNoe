# This is README
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
## 📚 فهرست جامع پایگاه دانش

{% assign pages_by_dir = site.html_pages | sort: "path" | group_by_exp: "item", "item.dir" %}
{% for group in pages_by_dir %}
  {% if group.name != "/" %}
<details class="readme-tree" open>
  /*<summary>📂 {{ group.name | remove_first: "/" | remove_last: "/" }}</summary>*/
  <summary>📂 {{ group.name | split: "/" | last }}</summary>
  <ul>
    {% for p in group.items %}
      <li>
        <a href="{{ p.url | relative_url }}">{{ p.title | default: p.name | replace: ".html", "" }}</a>
      </li>
    {% endfor %}
  </ul>
</details>
  {% endif %}
{% endfor %}
