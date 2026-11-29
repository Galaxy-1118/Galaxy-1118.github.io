# Galaxy-1118 的博客

个人博客源码，用来记录学习笔记，以及用 Ubuntu Server 虚拟机搭建 Minecraft 服务器的过程。

- 站点地址：<https://galaxy-1118.github.io>
- 技术栈：[Hexo](https://hexo.io/) + [Butterfly](https://butterfly.js.org/) 主题
- 托管：GitHub Pages（`gh-pages` 分支）

## 写文章 / 发布

完整的写作与发布说明见 **[docs/写文章与发布.md](docs/写文章与发布.md)**。

最短流程（在博客目录下执行）：

```powershell
# 1. 新建文章
npx hexo new post "minecraft-server-01"

# 2. 本地预览：http://localhost:4000
npm run server

# 3. 发布：提交源码、生成网页、推送到 GitHub
.\publish.cmd "新增文章：Minecraft 服务器搭建（一）"
```

`publish.cmd` 会自动完成四步：

1. 把源码提交到 `main` 分支；
2. 用 Hexo 生成静态网页到 `public/`；
3. 把网页推送到 `gh-pages` 分支；
4. 把 `main` 分支推送到 GitHub。

推送完成后，GitHub Pages 通常 1～2 分钟内更新。打开 <https://galaxy-1118.github.io>，按 `Ctrl + F5` 强制刷新即可看到新文章。

## 仓库里的两个分支

| 分支 | 内容 | 说明 |
| --- | --- | --- |
| `main` | Hexo 源码（Markdown、配置、脚本） | 你日常编辑和提交的分支 |
| `gh-pages` | 生成的静态网页 | 由 `publish.cmd` 自动推送，**不要手动修改** |

## 本地环境

需要 Node.js 20.19 及以上版本（本机已安装 Node.js 26）。首次使用先安装依赖：

```powershell
npm install
```

常用命令：

| 命令 | 作用 |
| --- | --- |
| `npm run server` | 启动本地预览（<http://localhost:4000>），改文件会自动刷新 |
| `npm run build` | 只生成静态站点到 `public/` |
| `npm run clean` | 清理缓存和 `public/` |
| `npx hexo new post "标题"` | 新建文章 |
| `npx hexo new draft "标题"` | 新建草稿 |
| `npx hexo new page "about"` | 新建独立页面 |
| `.\publish.cmd "说明"` | 一键发布（生成 + 推送） |

## 目录结构

```
.
├─ docs/写文章与发布.md      # 写作与发布教程
├─ scaffolds/                # 新建文章/页面的模板
├─ source/
│  ├─ _posts/                # 文章（Markdown）
│  ├─ about/                 # “关于”页面
│  ├─ tags/                  # 标签总览页
│  ├─ categories/            # 分类总览页
│  └─ images/                # 文章里用到的图片
├─ _config.yml               # Hexo 站点配置
├─ _config.butterfly.yml     # Butterfly 主题配置
├─ publish.cmd / publish.ps1 # 一键发布脚本
└─ package.json
```

## 说明

- 文章全部是 Markdown，源文件在 `source/_posts/`，提交到仓库的是源码，不是构建产物。
- `public/`、`node_modules/`、`.deploy_git/` 已被 `.gitignore` 忽略。
- 主题样式、导航、头像等都在 `_config.butterfly.yml` 中修改。
- 推送使用 SSH 部署密钥（在 `~/.ssh/` 下），不需要每次输入密码。换电脑时需要重新配置密钥。

## License

个人博客内容版权归作者所有；主题与框架遵循各自的开源协议。
