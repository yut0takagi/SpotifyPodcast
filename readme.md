# Spotify Podcast

論文解説についてSpotifyで配信しており、その各回の解説ページを公開しております。

```bash
https://open.spotify.com/episode/2yh8KCcMa3endEqxvOA794?si=8uC_ehQfTxm1N6qX25rdJg
```

## 公開先

main に入ると、次の 2 か所に公開されます。

- https://podcast.takachanman.com （Cloud Run）: `deploy.yml` が `Dockerfile` でイメージを作り、`infra/` の Terraform で差し替えます。リポジトリ変数 `DEPLOY_READY` が `true` のときだけ動きます
- https://yut0takagi.github.io/SpotifyPodcast/ （GitHub Pages）

音声（`generated_data/`）はイメージに入れません。

手元で確かめるときは `docker build -t app . && docker run --rm -p 8080:8080 app` を実行し、http://localhost:8080 を開きます。
