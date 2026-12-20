# k-datafile-sav

K1931 · 统计调查数据 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SPSS (.sav) 统计调查系统文件头解析，校验 "$FL2"/"$FL3" 记录魔数、压缩标志 (0/1/2) 与合法个案/变量数。

## 架构与安装

根门面 [`datafile_sav.k`](datafile_sav.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_sav;`：

```sh
k add kense-labs/k-datafile-sav --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_sav.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、压缩标志与变量/个案数共 16 组 SAV 调查数据验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
