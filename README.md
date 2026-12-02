# industrial-drawing-reader

本机工业图纸识读技能（P&ID MVP），输出带证据和置信度的结构化 JSON。

> **人工复核提醒**：当前是规则 MVP，不是生产可用。输出为候选结果；低置信项与空几何不得当作“确认无”。欢迎在 GitHub / SkillHub 分享图纸类型、报错与实操效果，用于规则泛化。

## 快速开始

```bash
# 正式链路：cad-file-reader -> lis-skill-bus -> industrial-drawing-reader
bash $HOME/.codex/skills/lis-skill-bus/integration/industrial_bus_run.sh \
  --project 项目 --drawing /path/to/drawing.dxf -o ./my_output

# 直连模式仅用于开发/回归调试
bash scripts/demo.sh
bash scripts/run_pid.sh /path/to/drawing.dxf --from-cad-detail detail.json -o ./my_output
```

## 依赖

- `lis-skill-bus` >= 0.1.14（正式路由）
- `cad-file-reader` >= 0.25.0（唯一识图底座）
- `image-ocr`（本机已装）
- 本机 Python 运行时

## 边界

见 SKILL.md。

## 路由验证（2026-12-02）

- 样例 `examples/sample_pid.dxf`：cad_scan 得到 18 段几何 / 11 条块记录；
  bus push → bus pull → P&ID 消费 → `pid-v0` schema PASS。
- 输出 `symbol_count=6`、`connection_count=11`、`review_count=3`。该样例仅验证链路，
  不代表真实项目精度。
- 合成契约（1 条管线 + 2 块符号）：`--from-cad-detail` 可生成 1 条连接，schema PASS。

## 规格/公称直径规范化（s09 已回写）

- `scripts/pid_meta.py` 支持 `De110/外径110`、`中103/公称直径150/管径80`、分数英寸（`1/2"`、`3/4"`）、`N INCHES` 词与常见英寸转公称 DN（`1"=25`、`4"=100`）。
- `De/中` 及非标值按标准档就近近似，属概算辅助值，需设计复核，调用侧应保留 `review_required`。
