BUILD_DIR = build/jaspr
WRANGLER = npx wrangler

.PHONY: help build deploy deploy-pages deploy-worker clean setup

help:
	@echo "利用可能なコマンド:"
	@echo "  make setup          - jaspr_cli のインストールと依存関係の解決"
	@echo "  make build          - 静的サイトのビルド (target: static)"
	@echo "  make deploy         - フロント(Pages)とバックエンド(Worker)の両方をデプロイ"
	@echo "  make deploy-pages   - フロントエンド(Cloudflare Pages)のみデプロイ"
	@echo "  make deploy-worker  - バックエンド(Cloudflare Workers)のみデプロイ"
	@echo "  make clean          - ビルドディレクトリの削除"

setup:
	dart pub global activate jaspr_cli
	dart pub get
	@# ルートにある package.json 等の依存解決（もしあれば）
	@if [ -f "package.json" ]; then npm install; fi

build:
	@echo "Building Jaspr project..."
	jaspr build
	@# web フォルダから _redirects をコピー (Cloudflare Pages 用)
	@cp web/_redirects build/jaspr/_redirects || echo "Note: _redirects not found in web/"

deploy: deploy-worker deploy-pages

deploy-pages: build
	$(WRANGLER) pages deploy $(BUILD_DIR)

deploy-worker:
	@echo "Deploying Cloudflare Worker via wrangler.jsonc..."
	$(WRANGLER) deploy --config wrangler.jsonc
