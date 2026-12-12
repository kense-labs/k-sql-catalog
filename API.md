# 元数据内省接口草案

建议导入名为 `sql_catalog`。以下为讨论用伪签名，未承诺 K ABI。

```text
list_tables(input, options) -> Result
catalog_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 连接与参数化语句，首个夹具使用「为元数据内省构造最小有效连接与参数化语句，调用 list_tables。对照组覆盖空表、NULL 和带引号的参数」 |
| 成功 | 返回类型行或受影响行数，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。事务出错后恢复或丢弃连接 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
