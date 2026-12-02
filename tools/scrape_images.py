import re
import urllib.request

URLS = [
    "https://walledcitylahore.gop.pk/gates/",
    "https://walledcitylahore.gop.pk/monuments/",
    "https://walledcitylahore.gop.pk/bazaars/",
    "https://walledcitylahore.gop.pk/havelis/",
    "https://walledcitylahore.gop.pk/royal-trail/",
    "https://walledcitylahore.gop.pk/walled-city/",
    "https://walledcitylahore.gop.pk/",
    "https://walledcitylahore.gop.pk/gates-of-walled-city-conservation/",
]

pat = re.compile(
    r"""(?:src|data-src|data-lazy-src|href)=["']([^"']+\.(?:jpg|jpeg|png|webp)[^"']*)["']""",
    re.I,
)
wp = re.compile(
    r"""https?://[^"'\\s]+wp-content/uploads/[^"'\\s]+\.(?:jpg|jpeg|png|webp)""",
    re.I,
)


def normalize(url: str) -> str:
    if url.startswith("//"):
        return "https:" + url
    if url.startswith("/"):
        return "https://walledcitylahore.gop.pk" + url
    return url


for page in URLS:
    try:
        req = urllib.request.Request(page, headers={"User-Agent": "Mozilla/5.0"})
        data = urllib.request.urlopen(req, timeout=40).read().decode("utf-8", "ignore")
        found = []
        for match in pat.findall(data):
            u = normalize(match)
            if "wp-content" in u and u not in found:
                found.append(u)
        for match in wp.findall(data):
            u = normalize(match)
            if u not in found:
                found.append(u)
        print("===", page, "count", len(found))
        for u in found[:50]:
            print(u)
    except Exception as exc:
        print("ERR", page, exc)
