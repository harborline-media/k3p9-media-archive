#!/bin/bash
T="$GH"
R=harborline-media/k3p9-stage-8v2rebuild
REL=487448146
D="/content/drive/MyDrive/urea plant animation"
if [ -z "$T" ]; then echo "NO_TOKEN"; exit 1; fi
up () {
  if [ ! -f "$1" ]; then echo "MISSING $1"; return; fi
  echo "start $2 $(stat -c%s "$1")"
  curl -s -X POST -H "Authorization: token $T" -H "Content-Type: application/octet-stream" -T "$1" "https://uploads.github.com/repos/$R/releases/$REL/assets?name=$2" > /tmp/r.json
  python3 -c "import json;d=json.load(open('/tmp/r.json'));print('ok',d.get('name'),d.get('size'),d.get('state'),d.get('message',''))" 2>/dev/null || head -c 300 /tmp/r.json
  echo
}
up "$D/HP Ejector 322F001/HP Ejector 322F001 - AR.mp4" ej_ar_orig.mp4
up "$D/HP Ejector 322F001/HP Ejector 322F001 - EN.mp4" ej_en_orig.mp4
up "$D/HP Scrubber 322E003/HP Scrubber 322E003 - AR.mp4" scr_ar_orig.mp4
up "$D/HP Scrubber 322E003/HP Scrubber 322E003 - EN.mp4" scr_en_orig.mp4
up "$D/HP Stripper 322E001/HP Stripper 322E001 - AR.mp4" stp_ar_orig.mp4
up "$D/HP Stripper 322E001/HP Stripper 322E001 - EN.mp4" stp_en_orig.mp4
up "$D/Urea Reactor 322R001/322R001 HP Urea Reactor - AR.mp4" rct_ar_orig.mp4
up "$D/Urea Reactor 322R001/322R001 HP Urea Reactor - EN.mp4" rct_en_orig.mp4
echo STAGEDONE
