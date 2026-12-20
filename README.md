# k-geometry-nurbs

K1826 · 有理样条曲面 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有理二次 NURBS 样条曲面/曲线定点采样，严格校验权重 w>0 与参数 u,v∈[0,1000]，满足凸包性与端点插值不变量。

## 架构与安装

根门面 [`geometry_nurbs.k`](geometry_nurbs.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_nurbs;`：

```sh
k add kense-labs/k-geometry-nurbs --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_nurbs.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：参数 u/v 越界与正/非正权重组合共 32 组 NURBS 采样验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
