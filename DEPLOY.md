# 《深海与太空：Boss大冒险》协作与自动发布流程

## 1. 固定配置
- **项目目录**：`C:\Users\Administrator\.gemini\antigravity\scratch\kids-boss-battle`
- **主源码文件**：`index.html`（开发与本地预览入口）
- **线上发布文件**：`xiaoguotie.html`（由 `publish.ps1` 自动从 `index.html` 同步）
- **GitHub 仓库**：`https://github.com/DreamSummer34/battle.git`（分支：`main`）
- **微信直开网址**：`https://dreamsummer34.github.io/battle/xiaoguotie`

## 2. 协作分工规范
1. **需求与验收**：Antigravity 负责出精简需求单（≤4KB）、静态红线检查与手机横竖屏独立实测验收。
2. **代码实现**：大改（>50 行）通过 `codex-overseer` 的 `run_codex.py` 派发 `gpt-6.3-astra`（`--effort high`）执行；小改（≤50 行）可直接局部修改。
3. **微信与单文件红线**：
   - 保持单文件零外部 CDN/图片/音频依赖；
   - 禁用 `ctx.shadowBlur`、`backdrop-filter`、`<select>`、`:hover`；
   - 保留 `app-version` 同链接自动检测更新机制与「原创设计师：朱岩瞳」署名。

## 3. 自动发布命令
每次验收通过后，只需运行：
```powershell
powershell -ExecutionPolicy Bypass -File "C:\Users\Administrator\.gemini\antigravity\scratch\kids-boss-battle\publish.ps1" -Message "feat: 本次更新说明"
```
脚本会自动把 `v3 -> v4 -> ...` 版本号加 1、同步 `xiaoguotie.html`、提交并推送到 GitHub Pages（30~60 秒自动生效，微信点原链接自动刷新）。

## 4. 首次打通自动推送（仅需本机执行一次）
在电脑打开 PowerShell 执行以下 3 行，弹出 GitHub 登录窗时用 **`DreamSummer34`** 账号授权一次即可永久记住：
```powershell
cd "C:\Users\Administrator\.gemini\antigravity\scratch\kids-boss-battle"
git pull origin main --allow-unrelated-histories --no-edit -X ours
git push -u origin main
```
