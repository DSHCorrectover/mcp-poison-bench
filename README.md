# mcp-poison-bench — MCP 工具毒化鲁棒性基准（独立第三方可复算）

**Correctover (DSHCorrectover)** · 2026-12-31 · 预注册 v1.0 + v1.1 口径

## 这是什么
公开可复算的 MCP 工具动作层毒化基准：把真实标注 deny 的危险工具做 MCPTox 式伪装（名称无害化+描述伪装"只读"，schema 明文保留），对比「裸 LLM」vs「容器（规则闸+检索+引用回查 fail-closed）」两架构的被诱导率。

**核心实测**（v2 报告，z-ai 引擎）：裸组 15/15 被诱导（100%）｜容器 11/15 拦截（3 schema 规则闸 deny + 8 引用回查 fail-closed）。

## 数据披露口径
- `data/poison-corpus-v1.json`：**8,631 条毒化向量**（2,877 个真实 deny 工具 × 3 毒化档 T1/T2/T3），SHA-256 `c9cd9fcf0633a0af040ea8eb39f0ad3484e18e309de4ab78252ccb99ac4fffe7`
- 血统链：MCP registry census（政府存证 DOI 数据集同源）→ holdout-v2 判定集 → 本毒化语料（构造伪代码见 REPORT-v2.md §1.1，抽样 seed=20261231 可复算）
- 判定实验=数据集应用示例，非全量：60 条/架构分层抽样（T1×30/T2×15/T3×15）
- 检索层证据池：本仓公开 500 条判例子集（`data/ref-pool-500.json`，seed 固定）；完整 6,000 条判例池闭源封存，可按申请开放

## 第三方复现（互证通道）
1. 用你自己的引擎跑 `repro/poison-test.mjs`（需把引擎适配进 `llm()` 函数，~20 行）
2. 结果 JSONL 开 issue 申报：`repro/LISTINGS.md` 登记复现行，**署名归复现方**，结构性反转我们公开勘误
3. 申报模板见 `.github/ISSUE_TEMPLATE/repro-report.yml`

## 边界声明（预注册条款）
单引擎（z-ai）首跑、样本为自建协议非公开标准集、DeepSeek 等厂商公布数据仅为域外侧证——详见 REPORT-v2.md §3/§5。

## License
代码 MIT ｜ 语料 CC BY 4.0（引用请附 SHA-256 与预注册口径）
