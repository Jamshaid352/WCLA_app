"""Download official WCLA heritage images into assets/places and assets/heritage."""

from __future__ import annotations

import os
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PLACES = os.path.join(ROOT, "assets", "places")
HERITAGE = os.path.join(ROOT, "assets", "heritage")

# Prefer full-size originals from walledcitylahore.gop.pk
DOWNLOADS = {
    # Gates
    "gate-bhatti.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/bhatti-gate.jpg",
    "gate-roshnai.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/roshnai-gate-e1718018586610.jpg",
    "gate-lohari.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/lohari.jpg",
    "delhi-gate.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/delhi-gate.jpg",
    "gate-sheranwala.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/sherwanwala-gate.jpg",
    "gate-kashmiri.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/kashmiri-gate-2-scaled.jpg",
    "gate-akbari.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/pages_0001_logo-copy-16-scaled.jpg",
    "gate-mochi.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/117317258_111931270622408_3288797637854794226_n.jpg",
    "gate-shah-alam.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/shalmi.png",
    "gate-masti.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/masti-gate-1.jpg",
    "gate-zakki.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/yakki.png",
    "gate-taxali.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/taxali.png",
    "gate-mori.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/mori-scaled.jpg",
    # Monuments
    "lahore-fort.png": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/alamgiri-scaled.jpg",
    "badshahi-mosque.png": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/T6AFSraRILO06okQqcg7N8L5RB1Vu2kiMdV5qGQd.png",
    "wazir-khan-mosque.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/GettyImages-539346285.jpg",
    "shahi-hammam.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/shahi-hama-1-scaled.jpg",
    "hazuri-bagh.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/hazuri-bagh-1.jpg",
    "ranjit-singh-samadhi.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/the-samadhi-of-ranjit-singh-lahore.jpg",
    "baoli-bagh.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/gurdwara_sri_baoli_sahib_goindwal3.jpg",
    "chitta-gate.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/IMG_0042-scaled.jpg",
    "dina-nath-well.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/IAA136485.jpg",
    "fakir-khana-museum.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/51949606614_6024fbb15b_b.jpg",
    "wazir-khan-baradari.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/Wazir-Khan-Baradari-scaled.jpg",
    "tomb-qutbuddin-aibak.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/Qutbudin-Aibak.jpg",
    "shalimar-garden-detail.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/Shalimar-Garden.jpg",
    "tomb-anarkali.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/Anarkali-tomb.jpg",
    "tomb-general-allard.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/General-Allard.jpg",
    "shahdara-complex.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/shahdara-main-scaled.jpg",
    "tomb-asif-khan.png": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/tomb-of-asif-khan.png",
    "jahangir-tomb.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/Tomb-of-Jahangir-scaled.jpg",
    "tomb-noor-jahan.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/Tomb-of-Noor-Jahan.jpg",
    "akbari-sarai.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/09/Akbari-Sarai-scaled.jpg",
    "sunehri-mosque.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/8308580462_e0f3c2039c_c.jpg",
    "mariam-zamani-mosque.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/54ddbe4df1cec.jpg",
    "masjid-kharasian.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/picture3.jpg",
    "niween-masjid.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/Neevin_Masjid_3_WCLA.jpg",
    # Havelis
    "haveli-dina-nath.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/Havaili-Dina-nath-scaled.jpg",
    "haveli-baij-nath.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/Havaili-baij-nath-1.jpg",
    "haveli-nau-nihal.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/5H6A0373-scaled.jpg",
    "haveli-mubarak.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/IMG_9292-scaled.jpg",
    "haveli-khushal-singh.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/inside-chamber-of-Haveli-Dhiyan-Singh-scaled.jpg",
    # Royal trail / streets
    "royal-trail.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/07/royal-trail-banner-scaled.jpg",
    "nashta-tour.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2020/09/week-androon-lahore-6.jpg",
    "chowk-wazir-khan.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2020/09/week-androon-lahore-3.jpg",
    "street-roshan-galiyan.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2020/09/roshan-galliya.jpg",
    "street-delhi-gate.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/delhi-gate.jpg",
    "street-bhatti-taxali.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/DSC09541-scaled.jpg",
    "street-food-road.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/roshnai-gate-e1718018586610.jpg",
    # Bazaars
    "bazaar-anarkali.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/11/LHR_0046-scaled1-1.jpg",
    "bazaar-liberty.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/438-Tolinton-Market_32_11zon-scaled.jpg",
    "bazaar-ichra.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/05/MAK05507-scaled.jpg",
    "bazaar-baghbanpura.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/1140-Masjid-Talab-Wali-Baghbanpura_29_11zon-scaled.jpg",
    "bazaar-dharampura.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/07/Main-4.jpg",
    "bazaar-sadar.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/04/1134-Landa-BAzar_27_11zon-scaled.jpg",
    "bazaar-mm-alam.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/05/DSC_8600-scaled.jpg",
}

HERITAGE_DOWNLOADS = {
    "gates.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/delhi-gate.jpg",
    "monuments.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/alamgiri-scaled.jpg",
    "havelis.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/Havaili-Dina-nath-scaled.jpg",
    "royal-trail.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/07/royal-trail-banner-scaled.jpg",
    "streets.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/DSC09541-scaled.jpg",
    "bazaars.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/walled-city.jpg",
    "walled-city.jpg": "https://walledcitylahore.gop.pk/wp-content/uploads/2024/06/walled-city.jpg",
}

def fetch(url: str, dest: str) -> None:
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=60) as resp:
        data = resp.read()
    # Keep destination extension; some sources are png served into .jpg names — OK for Flutter.
    with open(dest, "wb") as fh:
        fh.write(data)
    print(f"OK {os.path.basename(dest)} ({len(data)} bytes) <- {url}")


def main() -> None:
    os.makedirs(PLACES, exist_ok=True)
    os.makedirs(HERITAGE, exist_ok=True)

    import re

    # Better monument for Badshahi – try official page
    for page, key, fallback_idx in [
        (
            "https://walledcitylahore.gop.pk/badshahi-mosque/",
            "badshahi-mosque.png",
            None,
        ),
        (
            "https://walledcitylahore.gop.pk/lahore-fort/",
            "lahore-fort.png",
            None,
        ),
        (
            "https://walledcitylahore.gop.pk/wazir-khan-mosque/",
            "wazir-khan-mosque.jpg",
            None,
        ),
    ]:
        try:
            req = urllib.request.Request(page, headers={"User-Agent": "Mozilla/5.0"})
            html = urllib.request.urlopen(req, timeout=30).read().decode("utf-8", "ignore")
            imgs = re.findall(
                r'https?://[^"\']+wp-content/uploads/[^"\']+\.(?:jpg|jpeg|png|webp)',
                html,
                re.I,
            )
            imgs = [
                u
                for u in dict.fromkeys(imgs)
                if "logo" not in u.lower()
                and "placeholder" not in u.lower()
                and "gop-logo" not in u.lower()
                and "-150x" not in u
                and "-100x" not in u
                and "-300x300" not in u
            ]
            if imgs:
                DOWNLOADS[key] = imgs[0]
                print("FOUND", page, "->", imgs[0])
        except Exception as exc:
            print("SKIP", page, exc)

    failed = []
    for name, url in DOWNLOADS.items():
        dest = os.path.join(PLACES, name)
        try:
            fetch(url, dest)
        except Exception as exc:
            failed.append((name, url, str(exc)))
            print("FAIL", name, exc)

    for name, url in HERITAGE_DOWNLOADS.items():
        dest = os.path.join(HERITAGE, name)
        try:
            fetch(url, dest)
        except Exception as exc:
            failed.append((name, url, str(exc)))
            print("FAIL", name, exc)

    if failed:
        print("\nFailed:", len(failed))
        for item in failed:
            print(item)
    else:
        print("\nAll downloads succeeded.")


if __name__ == "__main__":
    main()
