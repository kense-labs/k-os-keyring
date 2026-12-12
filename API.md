# 桌面密钥环接口草案

建议导入名为 `os_keyring`。以下为讨论用伪签名，未承诺 K ABI。

```text
get_secret(input, options) -> Result
keyring_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 平台上下文与请求，首个夹具使用「为桌面密钥环构造最小有效平台上下文与请求，调用 get_secret。对照组覆盖有权限和无权限的本地样例」 |
| 成功 | 返回系统能力快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少系统服务时明确报告不可用 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
