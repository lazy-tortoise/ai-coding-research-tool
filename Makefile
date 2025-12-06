# AI Coding Research Tool Makefile

.PHONY: build test clean install dev lint format

# 变量定义
BINARY_NAME=ai-coding-research-tool
VERSION=$(shell git describe --tags --always --dirty)
LDFLAGS=-ldflags "-X main.version=$(VERSION)"

# 默认目标
all: build

# 构建二进制文件
build:
	@echo "构建 $(BINARY_NAME)..."
	go build $(LDFLAGS) -o bin/$(BINARY_NAME) ./cmd

# 多平台构建
build-all:
	@echo "构建多平台二进制文件..."
	GOOS=linux GOARCH=amd64 go build $(LDFLAGS) -o bin/$(BINARY_NAME)-linux-amd64 ./cmd
	GOOS=darwin GOARCH=amd64 go build $(LDFLAGS) -o bin/$(BINARY_NAME)-darwin-amd64 ./cmd
	GOOS=windows GOARCH=amd64 go build $(LDFLAGS) -o bin/$(BINARY_NAME)-windows-amd64.exe ./cmd

# 运行测试
test:
	@echo "运行测试..."
	go test -v ./...

# 运行测试并生成覆盖率报告
test-coverage:
	@echo "运行测试并生成覆盖率报告..."
	go test -coverprofile=coverage.out ./...
	go tool cover -html=coverage.out -o coverage.html

# 代码检查
check:
	@echo "运行代码检查..."
	golangci-lint run

# 代码格式化
format:
	@echo "格式化代码..."
	go fmt ./...
	goimports -w .

# 安装依赖
deps:
	@echo "安装依赖..."
	go mod download
	go mod tidy

# 安装到本地
install: build
	@echo "安装 $(BINARY_NAME) 到本地..."
	cp bin/$(BINARY_NAME) $(GOPATH)/bin/

# 开发模式运行
dev:
	@echo "开发模式启动..."
	go run ./cmd/main.go start

# Web界面开发
web-dev:
	@echo "启动Web开发服务器..."
	cd web && npm run dev

# 构建Web界面
web-build:
	@echo "构建Web界面..."
	cd web && npm run build

# 启动数据库
db-up:
	@echo "启动数据库..."
	docker-compose up -d db

# 停止数据库
db-down:
	@echo "停止数据库..."
	docker-compose down

# 数据库迁移
db-migrate:
	@echo "运行数据库迁移..."
	go run ./cmd/main.go db migrate

# 清理构建文件
clean:
	@echo "清理构建文件..."
	rm -rf bin/
	rm -f coverage.out coverage.html
	cd web && rm -rf dist/

# 发布准备
release: clean test build-all
	@echo "发布准备完成..."

# 安装开发工具
install-tools:
	@echo "安装开发工具..."
	go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
	go install golang.org/x/tools/cmd/goimports@latest

# 生成API文档
docs:
	@echo "生成API文档..."
	swag init -g cmd/main.go

# Docker构建
docker-build:
	@echo "构建Docker镜像..."
	docker build -t $(BINARY_NAME):$(VERSION) .

# Docker运行
docker-run:
	@echo "运行Docker容器..."
	docker run -p 8080:8080 $(BINARY_NAME):$(VERSION)

# 初始化项目
init: install-tools deps
	@echo "项目初始化完成..."

# 帮助信息
help:
	@echo "可用命令:"
	@echo "  build        - 构建二进制文件"
	@echo "  build-all    - 构建多平台二进制文件"
	@echo "  test         - 运行测试"
	@echo "  test-coverage- 运行测试并生成覆盖率报告"
	@echo "  check        - 代码检查"
	@echo "  format       - 代码格式化"
	@echo "  install      - 安装到本地"
	@echo "  dev          - 开发模式运行"
	@echo "  web-dev      - 启动Web开发服务器"
	@echo "  web-build    - 构建Web界面"
	@echo "  clean        - 清理构建文件"
	@echo "  release      - 发布准备"
	@echo "  docker-build - 构建Docker镜像"
	@echo "  docker-run   - 运行Docker容器"
	@echo "  init         - 初始化项目"
	@echo "  help         - 显示帮助信息"