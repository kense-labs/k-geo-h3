# 有限域契约验证

- 实现提交 `b12b904fb6ed0e5e84f0e927eee380099485cb16`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为H3 风格六边形分层地理空间索引，实现二十面体基面映射、立方体轴向六边形取整 (q+r+s=0) 与 0..15 分辨率编码。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 12 个，为假的有 20 个。
- 输入边界为经纬度与分辨率 -1..16 共 32 组六边形索引编码及不变量验证。
- 契约文件 SHA-256 为 `5a60c6f424fd14155ae68c0ae58e568282cfe7deaf3ea65fd0f8ec82ac2262cf`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if res < 0 || res > 15 {` 改为 `    if res < 0 || res > 20 {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
