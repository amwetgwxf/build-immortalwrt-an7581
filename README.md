# ImmortalWrt / PonWrt airoha/an7581 GitHub Actions 云编译（带 SSH menuconfig）

File Tree
---------
```
.github/workflows/build-immortalwrt-an7581.yml   # 主 workflow
diy-part1.sh                                     # feeds 前：加第三方源
diy-part2.sh                                     # feeds 后：追加包/改默认
config/nokia_xg-040g-md.config                   # 官方源码非 UBI 最小配置
config/nokia_xg-040g-md-ubi.config               # UBI 变体最小配置（需 ponwrt 源码）
```

Usage
-----
1. Fork ImmortalWrt（或 pbs05/ponwrt、Loong1996/immortalwrt）。
2. 把本目录内容拷到 fork 仓库根目录（保留 `.github/` 目录结构）。
3. 赋予脚本可执行权限：
     chmod +x diy-part1.sh diy-part2.sh
   git add/update-index 记录权限：
     git update-index --chmod=+x diy-part1.sh diy-part2.sh
     git update-index --chmod=+x diy-part2.sh
4. push 后到 GitHub 仓库 Actions →
   "Build ImmortalWrt (airoha/an7581) with SSH menuconfig" → Run workflow。
   - repo_url：官方源码填 immortalwrt/immortalwrt；要 UBI / PON 驱动填 pbs05/ponwrt
     或 Loong1996/immortalwrt（分支 master-airoha）。
   - device_profile：官方源码选 nokia_xg-040g-md / nokia_valyrian / gemtek_w1700k；
     UBI 选 nokia_xg-040g-md-ubi（需 ponwrt / master-airoha 源码）。
   - ssh_debug=true 会在编译前断住，tmate 给出网页终端 / ssh 连接。
5. 连进去后执行：
     cd /workdir/openwrt && make menuconfig
   Target System=Airoha，Subtarget=an7581，Target Profile 按机型选，Save 后 Ctrl+D
   退出即自动继续 make download && make -j。
6. 产物在当次 run 底部 Artifacts：
   immortalwrt-an7581-<profile>-<run_number>.zip

Notes
-----
- ImmortalWrt 官方 snapshots 已提供 airoha/an7581，含
  nokia_xg-040g-md / nokia_valyrian / gemtek_w1700k 等 profile。
- nokia_xg-040g-md-ubi 是社区 UBI 变体，官方树没有，需 ponwrt 或 master-airoha 源码。
- PON 驱动（luci-app-pon / pon-drivers）官方 ImmortalWrt 不含，需 ponwrt 源码
  或在 diy-part1.sh 自行 git clone。
- 刷机前先 `sysupgrade -T` 校验；UBI 固件是 .itb，勿用 mtd write 强写；
  原厂 factory / bosa / ri / reservearea / dsd 分区先整片备份。
- tmate 免费 session 约 30 分钟超时，menuconfig 选完尽快 Ctrl+D。
