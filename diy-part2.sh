#!/usr/bin/env bash
# diy-part2.sh —— 在 feeds install 之后、make defconfig 之前执行
# 用途：往 .config 追加包选择、改默认 IP、注入 uci-defaults 等

set -e
cd "$(dirname "$0")"

# 示例：默认开 LuCI 中文 + ttyd（按需增删；没有 diy-part2 也能进 menuconfig 手选）
# echo 'CONFIG_PACKAGE_luci-i18n-base-zh-cn=y' >> .config
# echo 'CONFIG_PACKAGE_luci-app-ttyd=y'        >> .config
# make defconfig

echo "diy-part2: done"
