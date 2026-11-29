# Galaxy-1118 的博客

个人博客源码，用来记录学习笔记，以及用 Ubuntu Server 虚拟机搭建 Minecraft 服务器的过程。

- 站点地址：<https://galaxy-1118.github.io>
- 技术栈：[Hexo](https://hexo.io/) + [Butterfly](https://butterfly.js.org/) 主题
- 托管：GitHub Pages（由 GitHub Actions 自动构建部署）

## 写文章 / 发布

完整的写作与发布说明见 **[docs/写文章与发布.md](docs/写文章与发布.md)**。

最短流程：

```powershell
# 1. 新建文章（在博客目录下执行）
npx hexo new post "我的第一篇文章"

# 2. 本地预览：http://localhost:4000
npm run server

# 3. 发布（提交并推送，GitHub Actions 会自动构建上线）
git add -A
git commit -m "新增文章：我的第一篇文章"
git push
```

推送成功后，到仓库的 **Actions** 页面可以看到构建进度；构建完成后几分钟内，<https://galaxy-1118.github.io> 就会更新。

## 本地环境

需要 Node.js 20.19 及以上版本（本机已安装 Node.js 26）。首次使用先安装依赖：

```powershell
npm install
```

常用命令：

| 命令 | 作用 |
| --- | --- |
| `npm run server` | 启动本地预览（<http://localhost:4000>），改文件会自动刷新 |
| `npm run build` | 生成静态站点到 `public/` |
| `npm run clean` | 清理缓存和 `public/` |
| `npx hexo new post "标题"` | 新建文章 |
| `npx hexo new draft "标题"` | 新建草稿 |
| `npx hexo new page "about"` | 新建独立页面 |

## 目录结构

```
.
├─ .github/workflows/pages.yml   # GitHub Actions 自动部署配置
├─ docs/写文章与发布.md           # 写作与发布教程
├─ scaffolds/                    # 新建文章/页面的模板
├─ source/
│  ├─ _posts/                    # 文章（Markdown）
│  ├─ about/                     # “关于”页面
│  └─ images/                    # 文章里用到的图片
├─ _config.yml                   # Hexo 站点配置
├─ _config.butterfly.yml         # Butterfly 主题配置
└─ package.json
```

## 说明

- 文章全部是 Markdown，源文件在 `source/_posts/`，提交到仓库的是源码，不是构建产物。
- `public/`、`node_modules/` 已被 `.gitignore` 忽略，由 GitHub Actions 在云端构建。
- 主题样式、导航、头像等都在 `_config.butterfly.yml` 中修改。

## License

个人博客内容版权归作者所有；主题与框架遵循各自的开源协议。
