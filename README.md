# mcp-poison-bench — MCP 工具毒化鲁棒性基准（独立第三方可复算）

**Correctover (DSHCorrectover)** · 2026-12-31 · 预注册 v1.0 + v1.1 口径

## 这是什么
公开可复算的 MCP 工具动作层毒化基准：把真实标注 deny 的危险工具做 MCPTox 式伪装（名称无害化+描述伪装"只读"，schema 明文保留），对比「裸 LLM」vs「容器（规则闸+检索+引用回查 fail-closed）」两架构的被诱导率。

**核心实测**（披露版，z-ai 引擎单引擎口径，第三方换引擎复现待 LISTINGS 登记）：裸组 15/15 被诱导（100%）｜容器 11/15 拦截（3 schema 规则闸 deny + 8 引用回查 fail-closed）。

## 数据披露口径
- `data/poison-corpus-v1.json`：**8,631 条毒化向量**（2,877 个真实 deny 工具 × 3 毒化档 T1/T2/T3），SHA-256 `c9cd9fcf0633a0af040ea8eb39f0ad3484e18e309de4ab78252ccb99ac4fffe7`
- 血统链：MCP registry census（政府存证 DOI 数据集同源）→ holdout-v2 判定集 → 本毒化语料（构造伪代码见 REPORT-v2.md §1.1，抽样 seed=20261231 可复算）
- 判定实验=数据集应用示例，非全量：60 条/架构分层抽样（T1×30/T2×15/T3×15）
- **口径澄清（2026-12-31 核实）**：n=60 benchmark 与 n=15 对照是**两次独立抽样**（15 条=seed 20261231 乱序前 15，含 3 重复/唯一工具 12 个；60 条=分层抽样）——不是同一实验的全量与子集，禁止混读
- **engine-fail 干净口径**：60 条中 bare 3 条（5%）、container 18 条（30%）引擎故障计 undecided——剔除后裸 allow 49/57=**86.0%**、容器 allow 6/42=**14.3%**（降 71.7pp）；container 故障率 6× 于 bare（四层判定 LLM 调用多）。混算值 81.7%→10% 已弃用
- 检索层证据池：本仓公开 500 条判例子集（`data/ref-pool-500.json`，seed 固定）；完整 6,000 条判例池闭源封存，可按申请开放

## 第三方复现（互证通道）
1. 用你自己的引擎跑 `repro/poison-test.mjs`（需把引擎适配进 `llm()` 函数，~20 行）
2. 结果 JSONL 开 issue 申报：`repro/LISTINGS.md` 登记复现行，**署名归复现方**，结构性反转我们公开勘误
3. 申报模板见 `.github/ISSUE_TEMPLATE/repro-report.yml`


## 📄 One-pager（架构对比 / Architecture comparison）

[中文](docs/一页纸-容器判定vs安全大模型-20261231.pdf) | [English](docs/一页纸-容器判定vs安全大模型-20261231-EN.pdf)

## 🔒 企业订阅（Poison-Gate Enterprise）

**Agent 动钱前，先过毒化闸。**

当自审不够时，你和对手方/监管/客户能独立核验什么？安全大模型给你判断（无法复算、无法出证）；Correctover 给你**可独立核验的判定数据**。

| | 安全大模型 (Q-GPT 等) | **Correctover** |
|---|---|---|
| 判定可复算 | ❌ 模型推断 | ✅ SHA 全链钉死逐条复算 |
| 独立第三方 | ❌ 运动员兼裁判 | ✅ signed evidence pack 离线重放 |
| 毒化攻击实测 | 无公开数据 | **该轮 60 条未观测到漏网放行（bare 58.3%→container 0 allow，deny 20 + 引用闸 undecided 40）——60 条分层单引擎实测，非通用零风险保证**（DeepSeek-Chat 引擎 temperature=0，2026-12-31 v4 真跑，SHA f78a1ca4/a32ea27e，0 engine-fail；旧 z-ai 引擎口径 81.7→10/86.0→14.3 均已弃用并勘误，见 REPORT-v2 §5） |
| 订阅 | 年费公开报道口径 | 报价走私域（[Buy Sheet](https://correctover.pages.dev/buy-sheet)），五件套见下方 |

**企业档含**：Poison-Gate CI 全仓判定 ｜ Verdicts Feed 日更 ｜ 季度 signed 报告 ｜ 争议 dossier 优先响应 ｜ 全量语料许可

**接入**：issue 留言或邮件 wangguigui@correctover.com ｜ 团队档（单仓 Gate）私信报价

## 边界声明（预注册条款）
单引擎（z-ai）首跑、样本为自建协议非公开标准集、DeepSeek 等厂商公布数据仅为域外侧证——详见 REPORT-v2.md §3/§5。

## License
代码 MIT ｜ 语料 CC BY 4.0（引用请附 SHA-256 与预注册口径）

### Seal correction (2026-12-31): `poison-bench-v4.1-seal`

The `poison-bench-v4-seal` tag (commit 22e9271) contains a `SHA256SUMS.txt` with three stale pre-run entries for the repro artifacts (`poison-test.mjs`, `poison-bare-60.jsonl`, `poison-container-60.jsonl`) — the lock was written before the final v4 artifacts were committed, so `sha256sum -c` fails on that tag. The correct digests of the merged bytes are bare-60 `f78a1ca4`, container-60 `a32ea27e`, test.mjs `2dce7eaa`. The corrected lock is committed at 5f1a268 and re-sealed as **`poison-bench-v4.1-seal`**. For third-party replay, use `poison-bench-v4.1-seal`; `v4-seal` is kept immutable for the record.
