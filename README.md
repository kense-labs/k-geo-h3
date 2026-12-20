# k-geo-h3

K1807 · 六边形地理索引 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

H3 风格六边形分层地理空间索引，实现二十面体基面映射、立方体轴向六边形取整 (q+r+s=0) 与 0..15 分辨率编码。

## 架构与安装

根门面 [`geo_h3.k`](geo_h3.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_h3;`：

```sh
k add kense-labs/k-geo-h3 --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_h3.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：经纬度与分辨率 -1..16 共 32 组六边形索引编码及不变量验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
