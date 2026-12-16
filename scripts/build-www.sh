#!/bin/bash
# 웹앱 파일을 www 폴더로 복사 (테스트 페이지, 폰트 원본, 빌드 설정 제외)
set -e
rm -rf www && mkdir www
for f in index.html offline.html privacy.html support.html manifest.webmanifest sw.js *.png *.jpg *.mp4 *.m4a; do
  [ -e "$f" ] && cp "$f" www/
done
echo "www ready: $(ls www | wc -l) files"
