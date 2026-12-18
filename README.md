# ios-ai-builder

通过 AI 修改 SwiftUI 代码 → 推送到 GitHub → GitHub Actions (`macos-latest`) 自动编译未签名 `.ipa` → 发布到 GitHub Releases 供手机端直接下载并自签安装。

## 工作流

1. 修改 `Sources/` 下的 SwiftUI 代码（无需手动维护 `.xcodeproj`，由 `project.yml` + `XcodeGen` 自动生成）。
2. 提交并推送到 `main` 分支，自动触发 `.github/workflows/build-ipa.yml`。
3. 等待约 2~4 分钟构建完成，前往仓库 **Releases** 页面直接下载 `.ipa` 安装包（公开仓库免登录直链）。
4. 在 iPhone 上导入自签工具（如 SideStore / Feather / TrollStore 等）签名安装体验。
