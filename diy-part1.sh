#!/usr/bin/env bash
# diy-part1.sh —— 在 ./scripts/feeds update -a 之前执行
# 用途：追加第三方 package 源（git clone 到 package/ 下）、替换 feeds.conf.default
# 不需要就保持原样。

set -e
cd "$(dirname "$0")"

echo "diy-part1: nothing to do (添加第三方源请在此 git clone 到 package/)"

# 示例（按需取消注释）：
# git clone --depth=1 https://github.com/some/luci-app-xxx.git package/custom/luci-app-xxx
