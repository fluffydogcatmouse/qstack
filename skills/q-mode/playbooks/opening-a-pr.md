### 收尾：整理提交与 PR

每个工作流结束时执行。

1. 从主干的 worktree 工作，不混入无关改动。
2. 用 rebase 整理成小而可合的提交，每个提交以可验证状态结束，参照 `../../q-principle-sequence-verifiable-units/SKILL.md`。
3. 提交信息标题用 `type(scope): 主题`，主题里尽量点名真实符号。正文先写为什么，再写改了什么。需要时补范围、权衡、影响面和验证方式。
4. 有 `gh` 时用 `gh pr create` 开 PR；没有就只整理本地提交，把分支和后续动作告诉用户。
5. 开 PR 默认 ready，不用 draft，除非用户要求。

提交信息和 PR 描述按 `../../q-unslop/SKILL.md` 的标准写。
