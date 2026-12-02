# AGENTS.md

本仓库是 qstack，一套中文 agent 工程技能。

## 结构

```
.
├── README.md
├── LICENSE
├── AGENTS.md
├── scripts/install.sh        # 把技能软链到 ~/.agents/skills
└── skills/
    ├── q-mode/               # 调度入口和核心工作流
    │   ├── SKILL.md
    │   └── playbooks/
    ├── q-<name>/             # 操作型技能
    └── q-principle-<name>/   # 原则，供其他技能按路径引用
```

## 写作约定

- 正文、描述、标题用中文。技术术语、代码标识符、命令保持原文。
- 目录名和 frontmatter 的 `name` 用小写 kebab-case，以 `q-` 开头，并与目录名一致。Claude Code 的 skill name 不支持中文。
- 每个技能一个 `SKILL.md`。description 写清触发条件，不写营销话术。
- 默认 `disable-model-invocation: true`，由用户或 `q-mode` 显式调用。
- 原则文件保持短小，一条原则一个文件。其他技能用相对路径引用原则，不要复制正文。
- 不绑定具体模型或 agent 厂商。需要并行或分工时，写清角色，并给出环境不支持时的降级方案。
- 技能自带的 `references/`、`scripts/` 和示例随目录一起维护。从 pstack 原样移植的文件保持可运行，翻译放在 `SKILL.md` 或参考文档里。
- 新增技能前先查 `q-mode` 的原则索引和路由表，避免重复；写完把技能加进 README 和 `q-mode` 路由表。

## 添加技能

1. 建 `skills/q-<name>/SKILL.md`。
2. 写 frontmatter 和中文正文。
3. 在 README 的技能表里加一行。
4. 属于核心工作流时，更新 `q-mode` 的路由表。
5. 用 `./scripts/install.sh` 安装后，输入 `/q-<name>` 确认可调用。

## 提交

- 一个提交只做一件事。
- 提交信息用 `type(scope): 中文主题`。
- 修改原则或技能的行为时，说明原因和影响。
