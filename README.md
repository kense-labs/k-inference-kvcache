# k-inference-kvcache

K1734 · 注意力缓存管理 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

PagedAttention 分页 KV-Cache 显存块预留器，按页粒度分配新令牌页并防止页池越界分配。

## 架构与安装

根门面 [`inference_kvcache.k`](inference_kvcache.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import inference_kvcache;`：

```sh
k add kense-labs/k-inference-kvcache --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](inference_kvcache.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总页数、已用页数、页大小与请求新增令牌数共 24 组状态，验证页数守恒。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
