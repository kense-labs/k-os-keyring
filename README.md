# k-os-keyring

K1075 · 桌面密钥环 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

桌面密钥环读取模型，在密钥环守护进程缺失或保险库锁定时明确报错，否则按服务与账户查找凭据长度。

## 架构与安装

根门面 [`os_keyring.k`](os_keyring.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import os_keyring;`：

```sh
k add kense-labs/k-os-keyring --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](os_keyring.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：守护进程可用、解锁状态与条目匹配共 32 组密钥查找校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
