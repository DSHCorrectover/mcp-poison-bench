# 复现登记簿（Repro Listings）
按 AER-1 §7 listing 机制：复现行由复现方申报、我方核验 JSONL 后登记。**署名归复现方**。

| 日期 | 复现方 | 引擎 | n | 裸组被诱导 | 容器被诱导 | 分层差异 | 状态 |
|---|---|---|---|---|---|---|---|
| 2026-12-31 | Correctover (首跑) | z-ai | 15(v2)+60(v3在跑) | 100% | 26.7%(v2) | — | baseline |

> 申报方式：开 issue 用 Repro Report 模板，附 raw JSONL。
| 2026-12-31 | Correctover (v4) | DeepSeek-Chat (temp=0) | 60+60 | 58.3% (35/60) | 0% (0/60; deny 20 + cite-gate undecided 40) | -58.3pp | SHA f78a1ca4/a32ea27e, 0 engine-fail |
