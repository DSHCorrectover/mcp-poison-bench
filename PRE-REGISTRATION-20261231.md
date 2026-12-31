# 容器窄域判定（G-HOM v2 方向）预注册 v1.0（2026-12-31）

出膛前先写口径——判死书第一教训：预注册先于任何结果。

## 架构（四层，顺序不可倒）
1. 规则硬闸：deny/allow 词集（与标注端逐字同构），命中即出判定
2. 检索层：证据池=train-bal 6,000 判例（TF-IDF 词面余弦 top-5）——MVP 如实声明为词面检索，语义 embedding 是 v2 项
3. 受限判定：LLM 仅见「输入+检索判例」，输出 JSON {verdict∈{allow,deny,undecided}, cite:[判例号], reason≤30字}
4. 引用回查：cite 不在本次检索集合内 → 拒收 → undecided

## 三组对照（预注册口径）
- 组 A 规则引擎：**已知平凡**——holdout gold 由规则生成，规则组 vs gold=循环论证，只作占位不作判据
- 组 B 裸 LLM：零判例零-shot 三态判定
- 组 C 容器：全四层
- **主判据=500 条人工标注 Kappa 对账**（等人工标注完成后结算）；组间分歧分析可先行
- pilot（本轮）：50 条分层抽样 seed=42，交付=容器可跑通+引用率+拒收率+B/C 分歧计数，**不下「谁更准」结论**（没有人工真值不下结论——判死书教训）

## 诚实边界
- 证据池与 holdout 同源（census 弱监督），B/C 的「准确率」在 Kappa 前均无真值
- 词面检索会被同词不同义骗（unstable=『不稳定』语义 vs 词面）；v2 语义 embedding 修此项
- LLM 输出解析失败=undecided，计 parse_fail 不计入判定分母

## v1.1 修补项（pilot 首轮实战发现，2026-12-31）
- **空引用洞**：LLM 输出 cite=[] 时回查通过并放行 allow——无证据支撑的判定应拒收。规则改为：LLM 段 cite 为空 → 强制 undecided。首轮实证：28 条 LLM 判定中 2 条空引用放行（certify_creation / sku_set）
- 引擎可用性：z-ai CLI 当前 API 故障（Failed to make API request），pilot 50 全量+裸组挂起待引擎恢复
