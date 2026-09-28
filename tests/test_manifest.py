#!/usr/bin/env python3
import json
from pathlib import Path
d=json.loads((Path(__file__).resolve().parents[1]/"authority"/"SOURCE-MANIFEST.json").read_text())
assert d["schema"]==2
assert d["product"]["version"]=="12.0.70"
assert d["runtime_status"]=="installed-graphics-resolved-activation-pending"
assert d["activation"]["sensitive_activation_material_in_git"] is False
print("manifest: PASS")
