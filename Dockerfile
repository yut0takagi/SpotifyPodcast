# 静的なページを nginx で返す。Cloud Run の入口は 8080

# root では動かさない nginx（8080 で待つ）
FROM nginxinc/nginx-unprivileged:1.30-alpine
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
# ページが使うものだけを載せる。音声（generated_data/）は Spotify で配信しているので入れない
COPY index.html episode.html /usr/share/nginx/html/
COPY data/ /usr/share/nginx/html/data/
COPY img/ /usr/share/nginx/html/img/
