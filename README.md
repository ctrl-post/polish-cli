# polish

一条命令润色 prompt，结果自动写入剪贴板。

基于 DeepSeek API，成本极低（约 ¥1 / 百万 token）。支持 Mac / Windows / Linux。

## 效果

```
1. 写好粗糙的 prompt → 复制到剪贴板
2. 终端输入 polish
3. 润色结果自动写入剪贴板 → 粘贴使用
```

不满意？`polish --undo` 一键恢复原始内容。

## 安装

### Mac / Linux

```bash
git clone https://github.com/ctrl-post/polish-cli.git
cd polish-cli
bash install.sh
```

安装完成后配置 API Key：

```bash
polish --config
```

### Windows

```cmd
git clone https://github.com/ctrl-post/polish-cli.git
cd polish-cli
install.bat
```

> 如果提示找不到 python，请先安装 [Python 3](https://www.python.org/downloads/)，安装时勾选 **Add Python to PATH**。

安装完成后打开**新的**命令行窗口，配置 API Key：

```cmd
polish --config
```

## 获取 DeepSeek API Key

1. 打开 [platform.deepseek.com](https://platform.deepseek.com)
2. 注册 / 登录
3. 进入 **API Keys** 页面
4. 点击 **Create API Key**，复制生成的 key
5. 运行 `polish --config`，粘贴 key 回车

新用户注册通常有免费额度，足够日常使用。

## 用法

| 命令 | 说明 |
|------|------|
| `polish` | 润色剪贴板内容，结果写回剪贴板 |
| `polish '文本'` | 直接润色参数文本，输出到终端 |
| `echo '文本' \| polish` | 管道输入，结果写入剪贴板 |
| `polish --undo` | 恢复上次润色前的原始内容到剪贴板 |
| `polish --show` | 润色剪贴板并在终端显示（不覆盖剪贴板） |
| `polish --config` | 配置 / 修改 API Key |
| `polish --help` | 显示帮助 |

## 也可以用环境变量配置 Key

```bash
# Mac/Linux — 加到 ~/.bashrc 或 ~/.zshrc
export DEEPSEEK_API_KEY=sk-xxxxxxxx

# Windows — 系统环境变量中添加 DEEPSEEK_API_KEY
```

设置了环境变量后，不需要运行 `polish --config`。

## 常见问题

**Q: 运行 polish 提示 "缺少依赖: pyperclip"**

重新运行安装脚本，或手动执行 `pip install pyperclip`。

**Q: 提示 "API 错误" 或 "请求失败"**

- 检查 API Key 是否正确：`polish --config` 重新配置
- 检查网络连接（DeepSeek API 需要访问外网）
- 如果在国内，可能需要配置代理

**Q: Windows 上安装后提示找不到 polish**

- 确认运行过 `install.bat`
- 关闭当前命令行窗口，重新打开一个新的
- 如果仍然不行，注销并重新登录 Windows

**Q: 润色结果不满意，想恢复原始文本**

```bash
polish --undo
```

## 文件说明

```
polish-cli/
├── polish          # 主脚本（跨平台）
├── polish.bat      # Windows 启动器
├── install.sh      # Mac/Linux 安装脚本
├── install.bat     # Windows 安装脚本
├── README.md       # 本文件
├── LICENSE         # MIT 开源协议
└── .gitignore
```

## License

MIT
