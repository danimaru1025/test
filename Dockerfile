# ベースイメージ
FROM node:22-alpine
# 作業ディレクトリ
WORKDIR /app

# パッケージインストール
COPY package.json package-lock.json
RUN yarn install
# ソースコードコピー
COPY . ./
# Next.jsアプリのビルド
RUN yarn build

# ポート公開
EXPOSE 3000
# コンテナ起動時に実行するコマンド
CMD ["yarn", "start"]

