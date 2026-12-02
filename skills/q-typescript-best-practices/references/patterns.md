# TypeScript 模式

`SKILL.md` 每条规则的代码示例。底层原则与语言无关。另见 `../../q-principle-type-system-discipline/SKILL.md` 和 `../../q-principle-boundary-discipline/SKILL.md`。

## 品牌类型

给基础类型打品牌，防止混用。在边界校验一次，下游代码信任类型。

```ts
type AgentId = string & { readonly __brand: "AgentId" };

function isAgentId(input: string): input is AgentId {
  return isUUID(input);
}

function parseAgentId(input: string): AgentId {
  if (!isAgentId(input)) throw new Error(`Invalid agent id: ${input}`);
  return input;
}

function focusAgent(id: AgentId): void {
  /* 输入已可信 */
}
```

保持 `readonly __brand: 'X'` 的形状。不要另造一套约定。

## 可辨识联合

用字面量判别字段建模变体。每个变体共享字段名，值互不相同，矛盾的组合就无法表达。

```ts
// 不要。布尔值加可选字段，允许矛盾状态存在。
type DiffState = { loading: boolean; diff?: GitDiff; error?: string };

// 要。只存在合法状态。
type DiffState =
  | { kind: "loading" }
  | { kind: "ready"; diff: GitDiff }
  | { kind: "error"; error: string };
```

选一个判别字段名（`kind`、`type`、`tag`），一直用它。

## 构造式建模

用全都合法的部件构造类型，不要用运行时检查去限制一个松散类型。

非空，用可变元组：

```ts
type NonEmpty<T> = [T, ...T[]];

// 不要：T[] 加一个每个调用方都得重复的长度检查
function pickWinner(entries: string[]): string {
  if (entries.length === 0) throw new Error("no entries");
  return entries[Math.floor(Math.random() * entries.length)];
}

// 要：这个类型的空值根本不存在
function pickWinner(entries: NonEmpty<string>): string {
  return entries[Math.floor(Math.random() * entries.length)];
}
```

普通 `T[]` 从外部到达时，用守卫收窄一次。事实随后跟着类型走：

```ts
const isNonEmpty = <T>(arr: T[]): arr is NonEmpty<T> => arr.length > 0;
```

偶数长度，用成对元组：

```ts
type Pairs<T> = [T, T][];
```

时间范围，用起点加时长：

```ts
// 不要：不变量写在注释里
type TimeRange = { start: Date; end: Date }; // start <= end

// 要：负范围写不出来；需要时再推导 end
type TimeRange = { start: Date; durationMs: number };
```

`durationMs` 保持普通数字。只有当原始数字可能被误传到需要时长的位置时，才给它打品牌，不要条件反射式地打。选一个让坏状态构造不出来的表示，再在上面暴露你需要的读法（`pairs.flat()`、`rangeEnd()` 辅助函数）。

## 最简的全函数类型

不要什么都加强。所有操作对整个 `T[]` 都成立时，保留 `T[]`：

```ts
const sum = (xs: number[]) => xs.reduce((a, b) => a + b, 0); // [] 得到 0，没问题
```

松散类型在使用点逼你说谎时，才加强。信号是 `!`、`arr[0] as T`，以及"不应该发生"的 throw：

```ts
// 不要：把不完整性偷偷带过编译器
function newestSession(sessions: Session[]): Session {
  return sessions.at(0)!;
}

// 要：加强输入；断言消失
function newestSession(sessions: NonEmpty<Session>): Session {
  return sessions[0];
}
```

把结果放宽成 `Session | undefined` 是另一种全函数签名。

## `unknown` 优于 `any`

外部数据永远是 `unknown`。使用前先收窄。

```ts
// 不要
function handle(input: any) {
  return input.foo.bar;
}

// 要
function handle(input: unknown) {
  if (typeof input === "object" && input !== null && "foo" in input) {
    // 已收窄；编译器验证访问
  }
}
```

外部来源包括 RPC 负载、`JSON.parse`、`postMessage`、IPC、文件内容、环境变量、数据库结果。

## schema 优先于手写守卫

为外部数据手写逐属性类型守卫之前，先找仓库已有的运行时 schema 库和 schema。让一个 schema 负责校验，并从它推导 TypeScript 类型。不要同时维护 schema、重复的 interface 和会漂移的守卫。

```ts
import { z } from "zod";

const UserSchema = z.object({
  id: z.string().uuid(),
  role: z.enum(["admin", "member"]),
});

type User = z.infer<typeof UserSchema>;

function parseUser(input: unknown): User {
  return UserSchema.parse(input);
}
```

失败是预期分支时用 `safeParse`。仓库用别的 schema 库时，用对应的推导辅助函数。不要为了一个守卫新增 schema 依赖。这条规则优先用代码库已经信任的 schema 系统。

## 不用 `as` cast

每个 `as` 都是潜在的运行时崩溃。只在类型系统验证过声明之后 cast。

```ts
import { z } from "zod";

// 不要
const user = data as User;

// 不要
function isUser(data: unknown): data is User {
  return typeof data === "object" && data !== null && "id" in data;
}

// 要
const userSchema = z.object({ id: z.string(), name: z.string() });
type User = z.infer<typeof userSchema>;

function parseUser(data: unknown): User {
  return userSchema.parse(data);
}
```

类型先有时，给校验器标注它要证明的类型。编译器随后会拒绝证明力不足的校验器。把下例对象里的 `name` 删掉，赋值就编译失败。

```ts
type User = { id: string; name: string };

const userSchema: z.ZodType<User> = z.object({ id: z.string(), name: z.string() });
```

从现有代码里移除 `as` 时，先弄清 TypeScript 为什么推不出来：

- 缺判别字段：加一个，改成可辨识联合。
- 来源类型过宽（例如 `Record<string, unknown>`）：收窄它。
- 边界没有类型：用拥有该形状的 schema 解析。只有确实没有 schema 时才新增。
- 确实无法表达：用品牌类型或 `satisfies`。

## 收窄层级

从最好到最后的顺序：

1. **可辨识联合的 switch / if。** 编译器自动收窄。
2. **`in` 运算符。** `"key" in obj` 收窄到包含该键的变体。
3. **`typeof` / `instanceof`。** 用于基础类型和类实例。
4. **自定义类型守卫。** 上面都不够时。
5. **`as` cast。** 只在验证之后。

```ts
function area(s: Shape): number {
  if ("radius" in s) return Math.PI * s.radius ** 2; // 收窄为圆
  return s.width * s.height; // 收窄为矩形
}
```

## 类型守卫

守卫必须真的验证它声称的东西。说谎的守卫比 `as` 更糟。

```ts
function isCircle(s: Shape): s is Shape & { kind: "circle" } {
  return s.kind === "circle";
}
```

能靠判别字段收窄时，优先收窄。

## 穷尽性

在 default 分支里，把判别字段赋给一个 `never` 类型的局部变量。

```ts
// 有返回值的 switch
function area(s: Shape): number {
  switch (s.kind) {
    case "circle":
      return Math.PI * s.radius ** 2;
    case "rect":
      return s.width * s.height;
    default: {
      const _exhaustive: never = s;
      return _exhaustive;
    }
  }
}

// 无返回值的 switch
function handle(s: Shape): void {
  switch (s.kind) {
    case "circle":
      drawCircle(s);
      break;
    case "rect":
      drawRect(s);
      break;
    default: {
      const _exhaustive: never = s;
      void _exhaustive;
    }
  }
}
```

有返回值的 switch 用 return 风格，语句型 switch 用 void 风格。

## `satisfies` 优于 `as`

`satisfies` 只校验，不收窄字面量类型。

```ts
// 不要。会拓宽，丢字面量类型。
const config = { theme: "dark", cols: 3 } as Config;

// 要。既校验又保留字面量类型。
const config = { theme: "dark", cols: 3 } satisfies Config;
// config.theme 是 "dark"（字面量），不是 string
```

## 边界校验

数据进入时校验一次，内部信任类型。见 `../../q-principle-boundary-discipline/SKILL.md`。

- **线上格式**（proto、JSON-RPC）：解析时用 `ignoreUnknownFields`，向前兼容的改动不会破坏旧客户端。
- **持久化 JSON：** 带版本的数据块，解析处包 try/catch。
- **不要重复校验**：调用链深处不再校验。

## 从 schema 派生类型

`.proto`、OpenAPI 规范、GraphQL schema 或数据库迁移已经定义了形状时，从生成的类型派生，不要重复写。

```ts
// 不要。形状重复，schema 一变就漂移。
type CheckSummary = {
  totalCount: number;
  checks: { name: string; status: string }[];
};
function renderChecks(s: CheckSummary) {
  /* ... */
}

// 要。从生成的 schema 类型派生。
import type { ChecksMessage } from "<generated module>";
function renderChecks(s: Pick<ChecksMessage, "totalCount" | "checks">) {
  /* ... */
}
```

写新 interface 前，先用 `Pick`、`Omit`、`Parameters`、`ReturnType`、`Awaited`、`typeof`。

## 对象参数

```ts
// 不要。交换两个参数，照样编译。
openFile(uri, {
  startLineNumber: 10,
  startColumn: 1,
  endLineNumber: 10,
  endColumn: 1,
});

// 要。与顺序无关，自解释。
openFile({
  uri,
  selection: {
    startLineNumber: 10,
    startColumn: 1,
    endLineNumber: 10,
    endColumn: 1,
  },
});
```

热路径跳过：逐帧渲染、分词器、解析器，以及分配成本重要的紧凑循环。
