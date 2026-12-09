# This is README
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
## 📚 فهرست جامع پایگاه دانش

{% assign pages_by_dir = site.html_pages | group_by_exp: "item", "item.dir" %}
{% for group in pages_by_dir %}
  {% if group.name != "/" %}
### 📂 پوشه: {{ group.name | remove_first: "/" | remove_last: "/" }}
    {% for page in group.items %}
- [{{ page.title | default: page.name | replace: ".html", "" }}]({{ page.url | relative_url }})
    {% endfor %}
  {% endif %}
{% endfor %}
