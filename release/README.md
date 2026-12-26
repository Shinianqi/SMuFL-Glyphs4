# 发布包

> 中文为准。[English](README.en.md) · [日本語](README.ja.md)

从 [Releases](https://github.com/Shinianqi/SMuFL-Glyphs4/releases) 下载需要的组件。两者可以单独安装。

| 组件 | 安装 | 卸载 |
|---|---|---|
| 分类表、图标和筛选器 | `SMuFL-Glyphs.pkg` | `SMuFL-Glyphs-Uninstall.pkg` |
| 元数据导出插件 | `SMuFL-Metadata.pkg` | `SMuFL-Metadata-Uninstall.pkg` |

## 安装与卸载

按 ⌘Q 完全退出 Glyphs，双击相应的 pkg，按向导操作，完成后重新打开 Glyphs。

安装器将文件写入当前登录用户的 `~/Library/Application Support/Glyphs 4/`。
如果已有 Glyphs 3 目录，分类表的安装和卸载也会处理该目录。Glyphs 3 内的使用效果未经验证。导出插件只支持 Glyphs 4。

### 未签名安装包

如果 macOS 提示无法验证安装包，请先确认下载来源。

1. 点 **完成**。
2. 打开 **系统设置 → 隐私与安全性**，滚到 **安全性**。
3. 找到刚被拦截的安装包，点 **仍要打开**。
4. 按提示用触控 ID 或密码确认，再点 **仍要打开**。

### 备份与恢复

从 1.1.1 起，pkg 和开发用的 `install.sh` 会把被替换或卸载的文件移至以下目录。每次操作单独保存，保留原有的相对路径。

```text
~/Library/Application Support/SMuFL for Glyphs/Backups/<时间-随机值>/Glyphs 4/
```

卸载时会保留与包内内容不同的同名图标。安装器遇到目标路径中的符号链接会停止。
如需恢复，请先退出 Glyphs，找到对应时间的备份，将需要的文件逐一复制回原位置。
卸载不会自动还原旧版。确认不再需要后，可以自行清理备份。

从旧版升级时如果出现 `Permission denied`，请在访达中选中提示的文件夹，按 ⌘I 检查「共享与权限」。当前用户需要能读写该目录。请仅处理报错的目录，保留其他字体和插件的权限设置。

## 手动安装

下载以 `-manual.zip` 结尾的附件，解压后阅读 `manual/SMuFL Glyphs/` 或
`manual/SMuFL Metadata/` 中的 README。手动复制前请自行备份同名文件。
分类表的许可与署名在 `SMuFL Licenses/`，插件的在包内 `Contents/Resources/`。

本地运行 `./install/build-release.sh` 生成 `release/pkg/` 和 `release/manual/`。这些目录不在 Git 中。
