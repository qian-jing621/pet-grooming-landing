#!/bin/bash

# 部署到 GitHub Pages 的脚本

# 检查是否在 Git 仓库中
if [ ! -d .git ]; then
    echo "❌ 错误：当前目录不是 Git 仓库"
    exit 1
fi

# 检查是否有远程仓库
if ! git remote -v | grep -q "origin"; then
    echo "❌ 错误：没有配置远程仓库"
    echo "请先在 GitHub 上创建仓库，然后运行："
    echo "git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
    exit 1
fi

# 推送到 GitHub
echo "🔄 正在推送到 GitHub..."
git push -u origin main

echo ""
echo "✅ 部署完成！"
echo ""
echo "接下来请执行以下步骤："
echo "1. 访问 https://github.com/YOUR_USERNAME/YOUR_REPO"
echo "2. 点击 'Settings' > 'Pages'"
echo "3. 在 'Source' 下选择 'main' 分支和 '/ (root)' 文件夹"
echo "4. 点击 'Save'"
echo ""
echo "几分钟后，您的网站将可以通过以下地址访问："
echo "https://YOUR_USERNAME.github.io/YOUR_REPO/"
