# WorkLoom PM ORCA

面向产品负责人和研发团队的开源工作区。团队从需求和交付目标开始，按岗位组织任务，检查实际生成的文档与源码，保存验证凭据。首次安装提供空工作区，通过配置启用 AI 产品经理和研发岗位。

[Orca 改造方案](docs/ORCA.md) · [源码基线](https://github.com/geniusdapeng-collab/workloom-pm/tree/8ee2c8d2aeeafda30382907d835c6351923b0f30) · [Apache-2.0](LICENSE)

## 启动与开通

1. 使用 `package.json` 指定的 Node.js 与 pnpm，执行 `pnpm install --frozen-lockfile`。从 `.env.example` 设置独立 PostgreSQL 连接。Docker 配置可用 `docker compose up -d postgres` 启动本机数据库。
2. 执行 `pnpm db:migrate`。向终端注入 `WORKLOOM_ORCA_OWNER_PASSWORD`，执行 `pnpm orca:owner <工作区识别码> <管理员邮箱> <工作区名称>`。完成后清除初始密码变量。
3. 执行 `pnpm app:dev` 启动 Electron，或执行 `pnpm preview:all` 打开 PC（4470）、移动（4471）和买家前台（4472）。用真实账号登录，进入「研发工作区」。行业包的装配和模型配置沿用工作台引导。
4. 正式模型由运行配置注入密钥。模型调用、权限和预算以真实回执为准。连接云端 Assistant 时使用独立域名和 `workloom-pm-orca` 签发目标，公钥经 `WORKLOOM_LAUNCH_PUBLIC_KEY_B64` 设置。

买家签名入口需配置 `SERVICE_C_WORKSPACE_ID`、`SERVICE_C_H5_ENTRY_SECRET` 与可信签发方，默认站点键为 `pm-orca`。本机试验可在没有模型和外部连接时验证空态与登录。

## 验证与参考

在 Orca 打开仓库后，依赖按锁文件安装。运行 `pnpm typecheck`、`pnpm test`、`pnpm -r --if-present build`、`pnpm product:verify` 和 `pnpm app --smoke`。原有合成用例只在显式启用的 `workloom_pm_orca_test_*` 本机隔离库运行。

- [任务与交付](docs/PM-DELIVERY.md)
- [模型与用量评测](docs/PM-EVALUATION.md)
- [云端研发工作台](docs/ASSISTANT-WORKBENCH.md)
- [Linux 部署说明](deploy/linux/README.md)
