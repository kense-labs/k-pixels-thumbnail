# 有限域契约验证

- 实现提交 `eb3bbf90d5c6d1d11ea5362860ed9dac6748aadb`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 缩略图等比适配算子，支持 Contain(内接)与 Cover(外接)模式，维持纵横比且内接模式严格满足 out <= max_box 与 >= 1x1。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 4 个，为假的有 4 个。
- 输入边界为源宽高、目标框宽高(0/100/200)与适配模式共 24 组缩略图验证。
- 契约文件 SHA-256 为 `8f70d834a16dc04f50762365f9d2deebbb1bc41cbb35eae39f0b756d037e3e5f`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.src_w * req.max_h >= req.src_h * req.max_w {` 改为 `    if req.src_w * req.max_h < req.src_h * req.max_w {` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
