import time
from urllib.request import urlopen

url = "<Den ip man nu har>:8000"
start = time.perf_counter()

with urlopen(url, timeout=3) as r:
data = r.read()
resultat = {
"url": url,
"statuskode": r.status,
"svartid": round(time.perf_counter() - start, 4),
"bytes": len(data)

print(resultat)
