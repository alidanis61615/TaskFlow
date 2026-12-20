"""Publish only fresh verified emulator evidence."""
import hashlib, json, os, shutil, sys
from pathlib import Path
version = "v1.2.0"
screens = [["taskflow-light","Görev listesi"],["taskflow-search","Görev arama"],["taskflow-completed","Tamamlanan görevler"],["taskflow-dark","Koyu tema"],["taskflow-planner","Haftalık plan"],["taskflow-focus","Odak modu"]]
reviewed = Path(sys.argv[1])
source = reviewed / "docs" / "media"
dest = Path("docs/media") / version
sha, run, repo = (os.environ[key] for key in ("GITHUB_SHA", "GITHUB_RUN_ID", "GITHUB_REPOSITORY"))
evidence = json.loads((source / "verification.json").read_text())
assert evidence["commit"] == sha, "Evidence does not match tested source"
apk = reviewed / "release-under-test.apk"
assert apk.stat().st_size > 100000, "Missing APK"
assert (source / "demo-android.mp4").stat().st_size > 10000, "Missing recording"
dest.mkdir(parents=True, exist_ok=True)
for name, label in screens + [["reopened-release", "Release APK yeniden açıldığında"]]:
    file = source / (name + ".png")
    assert file.stat().st_size > 10000, f"Missing screenshot: {name}"
    assert file.read_bytes()[:8] == b"\x89PNG\r\n\x1a\n", f"Invalid PNG: {name}"
    shutil.copy2(file, dest / file.name)
evidence["apk_sha256"] = hashlib.sha256(apk.read_bytes()).hexdigest()
evidence["workflow_run"] = run
(dest / "verification.json").write_text(json.dumps(evidence, ensure_ascii=False, indent=2) + "\n")
lines = ["<!-- ANDROID_REFRESH_START -->", "## Güncel Android ekranları — " + version, "",
    "Android API 35 emülatöründe çalışan yeni sürümden alınan gerçek ekranlar. Kayıtlar kurgusal demo verileridir. Release APK kurulmuş ve yeniden açıldıktan sonra kayıtların korunduğu doğrulanmıştır.", "",
    f"[Android doğrulama çalışması](https://github.com/{repo}/actions/runs/{run}) · [APK sürümü](https://github.com/{repo}/releases/tag/{version}) · [Doğrulama kaydı]({dest}/verification.json)", ""]
for i in range(0, len(screens), 2):
    pair = screens[i:i+2]
    lines.append("| " + " | ".join(label for _,label in pair) + " |")
    lines.append("| " + " | ".join("---" for _ in pair) + " |")
    lines.append("| " + " | ".join(f'<img src="{dest}/{name}.png" alt="{label}" width="250">' for name,label in pair) + " |")
    lines.append("")
lines += ["### APK yeniden açıldığında", f'<img src="{dest}/reopened-release.png" alt="Release APK yeniden açıldığında" width="250">', "", "Fiziksel cihaz testi yapılmamıştır.", "<!-- ANDROID_REFRESH_END -->"]
readme = Path("README.md")
text = readme.read_text()
start, end = "<!-- ANDROID_REFRESH_START -->", "<!-- ANDROID_REFRESH_END -->"
assert text.count(start) == 1 and text.count(end) == 1
readme.write_text(text[:text.index(start)] + "\n".join(lines) + text[text.index(end)+len(end):])
