package main

import (
	"fmt"
	"os"

	"github.com/spf13/cobra"
	"github.com/your-username/ai-coding-research-tool/internal/commands"
	"github.com/your-username/ai-coding-research-tool/internal/config"
	"github.com/your-username/ai-coding-research-tool/internal/database"
)

var (
	version = "dev"
	commit  = "unknown"
	date    = "unknown"
)

func main() {
	// 初始化配置
	cfg := config.Load()

	// 初始化数据库
	db, err := database.Init(cfg.Database.Path)
	if err != nil {
		fmt.Fprintf(os.Stderr, "Failed to initialize database: %v\n", err)
		os.Exit(1)
	}
	defer db.Close()

	// 创建根命令
	rootCmd := &cobra.Command{
		Use:   "ai-coding-research-tool",
		Short: "AI编程技巧调研工具",
		Long: `AI Coding Research Tool 是一个专门用于调研AI编程技巧的智能工具。
它能够自动收集、分析、分类和推荐最新的AI编程最佳实践。`,
		Version: fmt.Sprintf("%s (commit: %s, built: %s)", version, commit, date),
	}

	// 添加子命令
	rootCmd.AddCommand(commands.NewCollectCommand(cfg, db))
	rootCmd.AddCommand(commands.NewAnalyzeCommand(cfg, db))
	rootCmd.AddCommand(commands.NewClassifyCommand(cfg, db))
	rootCmd.AddCommand(commands.NewRecommendCommand(cfg, db))
	rootCmd.AddCommand(commands.NewSearchCommand(cfg, db))
	rootCmd.AddCommand(commands.NewBrowseCommand(cfg, db))
	rootCmd.AddCommand(commands.NewStatsCommand(cfg, db))
	rootCmd.AddCommand(commands.NewConfigCommand(cfg))
	rootCmd.AddCommand(commands.NewStartCommand(cfg, db))

	// 执行命令
	if err := rootCmd.Execute(); err != nil {
		fmt.Fprintf(os.Stderr, "Error: %v\n", err)
		os.Exit(1)
	}
}