# Rails 8.1 + Ruby 4.0 環境でUPKI証明書管理システムを構築
# 注意: 本番環境では適切なセキュリティ設定をしてください
FROM ruby:4.0.10

# 必要なパッケージのインストール
RUN apt-get update -qq && \
    apt-get install -y \
        build-essential \
        pkg-config \
        libsqlite3-dev \
        curl \
        git \
        vim \
        && apt-get clean \
        && rm -rf /var/lib/apt/lists/*

# 作業ディレクトリを設定
WORKDIR /app

# Gemfile をコピー (Gemfile.lock は存在する場合のみ)
COPY Gemfile Gemfile.lock* ./

# gem のインストール (Bundler は Ruby 4.0 同梱のものを使用)
RUN bundle install

# アプリケーションコードをコピー
COPY . .

# データベースの初期化とアセットのプリコンパイル
RUN bundle exec rails db:prepare RAILS_ENV=development
RUN bundle exec rails assets:precompile RAILS_ENV=development

# ポート3000を公開
EXPOSE 3000

# 起動時のヘルスチェック
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:3000/ || exit 1

# サーバー起動コマンド
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]