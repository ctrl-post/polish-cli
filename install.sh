#!/bin/bash
set -e

echo "=== polish 安装脚本 (Mac / Linux) ==="

# 检查 Python3
if ! command -v python3 &>/dev/null; then
    echo "错误: 未找到 python3，请先安装 Python 3"
    exit 1
fi
echo "✓ Python3: $(python3 --version)"

# 安装依赖
echo "安装依赖 pyperclip..."
python3 -m pip install pyperclip

# 目标目录
TARGET_DIR="$HOME/.local/bin"
mkdir -p "$TARGET_DIR"

# 复制脚本
cp "$(dirname "$0")/polish" "$TARGET_DIR/polish"
chmod +x "$TARGET_DIR/polish"

# 检查 PATH
if [[ ":$PATH:" != *":$TARGET_DIR:"* ]]; then
    SHELL_RC="$HOME/.bashrc"
    if [[ "$SHELL" == *"zsh"* ]]; then
        SHELL_RC="$HOME/.zshrc"
    fi
    echo "" >> "$SHELL_RC"
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$SHELL_RC"
    echo "已将 $TARGET_DIR 添加到 PATH (写入 $SHELL_RC)"
    echo "请运行 source $SHELL_RC 或重新打开终端"
fi

echo ""
echo "=== 安装完成 ==="
echo "运行 polish --config 配置 API Key 后即可使用"
