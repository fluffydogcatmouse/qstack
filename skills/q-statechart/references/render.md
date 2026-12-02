# 渲染图

用 npm 包 `pele@1.9.0` 渲染你展示的每个 `.mmd` 文件，把 SVG 给用户。Pele 只安装一次，装在仓库外。每个 SVG 写在对应 `.mmd` 文件旁边，同名。API 在 https://pele.run/api。给 `render` 传选项 `{ limit: 1_000_000, outputLimit: 8_000_000, maxEdges: 10_000 }`。Pele 的默认值比 500 个状态的图能用的更小。Pele 抛出 `PeleError` 时，把 Mermaid 文本和错误一起给用户。

## 颜色

Pele 忽略 Mermaid 的 `theme` 和 `themeVariables`。在 `.pele` 上设置它的 `--pele-*` CSS 变量。https://pele.run/theming 列出了这些变量。命令给每个状态所属组的颜色类，比如 `class sN teal`。它给每个坏状态标记 `class sN breaks` 或 `class sN mayBreak`，给最短 bug 路径上的每个状态标记 `class sN bugPath`，给 PROPERTY 反例中无限重复的每个状态标记 `class sN repeats`。Pele 把这些类放在状态节点上。用 CSS 给这些类上色。

`.mmd` 文件里有 `breaks` 和 `mayBreak` 的 `classDef` 行，任何 Mermaid 查看器都能显示 bug 标记。组颜色、`bugPath` 和 `repeats` 没有 `classDef`。Pele 把每个 `classDef` 的颜色写成节点的 `style` 属性，而 `style` 属性胜过普通 CSS 规则。所以下面标记的规则用 `!important`。没有它，深色主题会保留浅色标记颜色。bug 标记设置填充和文字，`bugPath` 和 `repeats` 设置边框。把标记规则放在组颜色之后，标记才能盖住组颜色。

这些颜色是建议，是旧技能的颜色。把它们放进每个 SVG 开头的 `<style>` 元素。每个 SVG 随后跟随查看器的浅色或深色设置。

```css
.pele {
  --pele-bg: #ffffff;
  --pele-fg: #1c1c1c;
  --pele-muted: #656565;
  --pele-line: #808080;
  --pele-surface: #fcfcfc;
  --pele-surface-alt: #f1f1f1;
  --pele-border: #c9c9c9;
}
.pele .blue rect { fill: #c3e0ff; }
.pele .orange rect { fill: #f0d3bf; }
.pele .purple rect { fill: #e3d5ff; }
.pele .yellow rect { fill: #f0dcbf; }
.pele .teal rect { fill: #bfe3df; }
.pele .tan rect { fill: #e5d9ce; }
.pele .pink rect { fill: #ffcbe6; }
.pele .breaks rect {
  fill: #ffecee !important;
  stroke: #e72e3b !important;
  stroke-width: 2.5px !important;
}
.pele .breaks text {
  fill: #cd2834 !important;
}
.pele .mayBreak rect {
  fill: #fff3e6 !important;
  stroke: #e8730c !important;
  stroke-width: 2.5px !important;
}
.pele .mayBreak text {
  fill: #b85a06 !important;
}
.pele .bugPath rect {
  stroke: #1680f3 !important;
  stroke-width: 2.5px !important;
}
.pele .repeats rect {
  stroke: #9b35d6 !important;
  stroke-width: 2.5px !important;
  stroke-dasharray: 6 3;
}
@media (prefers-color-scheme: dark) {
  .pele {
    --pele-bg: #1f1f1f;
    --pele-fg: #f5f5f5;
    --pele-muted: #acacac;
    --pele-line: #939393;
    --pele-surface: #121212;
    --pele-surface-alt: #2c2c2c;
    --pele-border: #4e4e4e;
  }
  .pele .blue rect { fill: #1b3857; }
  .pele .orange rect { fill: #573117; }
  .pele .purple rect { fill: #3c2e57; }
  .pele .yellow rect { fill: #573d17; }
  .pele .teal rect { fill: #174641; }
  .pele .tan rect { fill: #3d3127; }
  .pele .pink rect { fill: #57233e; }
  .pele .breaks rect {
    fill: #2e2021 !important;
    stroke: #cf2b35 !important;
  }
  .pele .breaks text {
    fill: #ff6463 !important;
  }
  .pele .mayBreak rect {
    fill: #2e2619 !important;
    stroke: #d0700f !important;
  }
  .pele .mayBreak text {
    fill: #ffa257 !important;
  }
  .pele .bugPath rect {
    stroke: #116dd2 !important;
  }
  .pele .repeats rect {
    stroke: #9a3fcf !important;
  }
}
```
