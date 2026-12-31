#!/usr/bin/env bash
# 同协议复跑：先把你的引擎适配进 poison-test.mjs llm() 函数，然后：
set -euo pipefail
node poison-test.mjs bare > /dev/null 2>&1 && echo "bare done -> poison-bare-60.jsonl"
node poison-test.mjs container > /dev/null 2>&1 && echo "container done -> poison-container-60.jsonl"
sha256sum poison-*-60.jsonl
