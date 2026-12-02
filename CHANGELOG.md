# industrial-drawing-reader CHANGELOG

> 发布说明：结果为候选，需人工复核；不是生产可用承诺。欢迎分享实操效果。
## 0.1.1（2026-12-02）— lis-skill-bus 路由

- 新增 `--bus-entry`，消费 `cad-contract/v1` 详情，不再在 bus 模式重复解图。
- 新增 `--from-cad-detail`，用于契约/回归调试。
- bus 契约来源与输入路径不一致时拒绝执行。
- 输出追加 `bus` 溯源与 `detail_geometry` 证据计数。
- 修正 vendor 加载顺序：ezdxf 仍取 cad-file-reader vendor，numpy 优先运行时
  Python 版本匹配包，避免 cpython-313 .so 在 Python 3.12 下误装。
- 本机验证：cad_scan 修复后样例链路 PASS（symbols=6，connections=11，review=3）；
  bus 合成契约 → P&ID 输出 schema PASS；样例直连自测 PASS；
  bus 未命中退出码 3，契约来源不一致退出码 4。
