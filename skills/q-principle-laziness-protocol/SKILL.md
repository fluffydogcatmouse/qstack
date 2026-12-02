---
name: q-principle-laziness-protocol
description: "在重构、评估改动规模，或想增加抽象、分层、信号传递时应用。优先删除，只做解决问题的最小改动。"
disable-model-invocation: true
---

# 偷懒协议

- **集中决策。** 同一个选择不要在多个地方重复。留一个唯一事实来源，把结果作为简单标志传下去。
- **最小化 diff。** 只做解决问题的最小改动。更少的行数胜过"优雅"的样板代码。
