import json
import sys

min_level = int(sys.argv[1]) if len(sys.argv) > 1 else 6

for line in sys.stdin:
    try:
        alert = json.loads(line)
    except ValueError:
        continue
    rule = alert.get("rule", {})
    if rule.get("level", 0) >= min_level:
        print(f"{alert.get('timestamp', '')[11:19]}  {rule.get('id'):>6}  lvl {rule.get('level'):<2}  {rule.get('description')}",
              flush=True)
