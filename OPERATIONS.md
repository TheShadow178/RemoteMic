# RemoteMic 发布与运营手册

此文档是长期可复用的开发与发布操作单。

## 1. 固定架构

```text
GitHub TheShadow178/RemoteMic
  ├─ 源码、设计与测试
  ├─ docs/          官网静态源文件（GitHub Pages）
  └─ Releases       PKG / DMG 与更新说明

官网
  └─ https://theshadow178.github.io/RemoteMic/

更新源
  └─ https://api.github.com/repos/TheShadow178/RemoteMic/releases?per_page=10
```

- 官网站点由 GitHub Pages 直接托管 `docs/`，推送 `main` 后自动构建，不再维护独立服务器或自定义域名。
- APP 通过 `Info.plist` 的 `VRReleasesURL` 读取 GitHub Releases；内置更新优先下载 `.pkg`，没有时退回 `.dmg`。
- 购买入口使用 APP 内置的 `Resources/Commerce/commerce.json`，所有店铺关闭时入口自动隐藏。

## 2. 目录职责

| 路径 | 用途 |
|---|---|
| `Sources/RemoteMic/` | APP 主程序：BLE/ATVV、双麦混音、UI、更新与商业配置 |
| `Sources/RemoteMicHIDHelper/` | root HID helper（按键独占与 XPC 回传） |
| `Sources/HIDHelperShared/` | APP 与 helper 共用的 XPC 协议与常量 |
| `Driver/` | 生成 `RemoteMicDriver.driver` 的构建脚本 |
| `Packaging/` | Info.plist、本地化与 PKG 安装脚本 |
| `Resources/` | 权限向导、商业入口与打赏图片 |
| `SelfTests/` | 离线自测与更新配置回归数据 |
| `docs/` | 官网静态源文件（GitHub Pages） |
| `Design/` | Logo 与 Figma 本地插件源稿 |

## 3. 发布规则

发布源为 GitHub Releases（`TheShadow178/RemoteMic`），一个版本对应一个 `v<version>` tag。

### 每次发版

1. 更新 `VERSION`、`Packaging/Info.plist` 的版本号与递增构建号。
2. 按需完成 Developer ID 签名与公证（当前为 ad-hoc 签名，未公证）。
3. 运行 `./release.sh`（可选参数为发布说明文件），它会自动跑自测、构建 PKG + DMG，并把两个安装包上传到 `v<version>` Release。
4. Release 必须同时附带 PKG 与 DMG：PKG 供首次安装与内置升级，DMG 供只想替换 APP 的老用户。
5. 在真实机器上验证 PKG 安装、DMG 覆盖更新和 APP 内“检查更新”。

### 附件要求

- 文件名以 `.pkg` 或 `.dmg` 结尾，内置更新只认这两种后缀。
- Tag 使用 `v<CFBundleShortVersionString>`；草稿与预发布版本默认不会被普通用户更新到。
- GitHub 自动为附件生成 `digest`（`sha256:` 开头），客户端会校验；手工上传时也要保留该字段。

### 回滚

- Release 出错时，用 `gh release upload <tag> <file> --clobber` 替换附件，或把 Release 标记为预发布。
- 不要删除仍被旧版本客户端引用的 Release。

## 4. 官网更新

1. 修改 `docs/` 下的静态页面、样式与图片。
2. 同步页面中的版本号、下载链接与更新日志。
3. 提交并推送到 `main`；GitHub Pages 会自动重新构建。
4. 用浏览器确认首页、下载入口与更新日志均可访问。

## 5. 发布前检查表

在本项目中，用户只要说“发版”，默认执行本节全部流程。小版本只更新版本信息和 Release Notes，不重做介绍页或 Marketing 素材；大版本再根据功能变化更新介绍页截图、文案和 Marketing 素材。

- [ ] 发版前审计：只暂存明确白名单，排除 `../marketing/`、内部运营材料、敏感信息与用户无关改动。
- [ ] 固化 `VERSION`、`CFBundleShortVersionString` 与递增构建号。
- [ ] 更新 `CHANGELOG.md`、README 当前版本和 GitHub Release Notes；小版本不重做 README 介绍结构。
- [ ] 更新官网/下载页版本号与小版本更新日志；大版本才按需更新介绍页截图、文案与 Marketing 素材。
- [ ] 运行自动测试、Release 构建、签名结构和安装包内容检查。
- [ ] 始终生成 PKG 给首次安装用户；驱动未变时同时生成 DMG，并把 `driver_update_required` 设为 `false`。
- [ ] 提交并推送明确白名单，打 Tag，创建附安装包的 GitHub Release。
- [ ] 部署后验证公网页面、APP 升级提示、PKG/DMG 与 GitHub Release。

长期发布阻断项仍需单独跟踪：Developer ID 签名与公证、BlackHole 驱动许可路线、新机 PKG 首装和旧机 DMG 覆盖升级。未完成时不得在发布说明中声称已公证或已完成全量安装验证。
