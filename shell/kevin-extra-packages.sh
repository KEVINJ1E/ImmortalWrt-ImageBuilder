#!/bin/bash
# =============================================================================
# KEVINJ1E 定制插件清单（ImmortalWrt 25.12.3 x86-64）
# 由 .github/workflows/build-x86-64-25.12.3-kevin.yml 在构建时追加到
# shell/apk-custom-packages.sh 末尾，不改动上游原文件。
# 依据原软路由（ImmortalWrt 24.10.6，已装 479 包）插件盘点结果编写。
#
# 与旧机的差异：
#   - luci-app-gecoosac / luci-app-uninstall(VUM 插件库)：25.12 无可用 apk，已弃用
#   - nft-qos：25.12 官方源已移除；改用基于 tc、与 nftables(fw4) 兼容的 luci-app-eqos
#     （支持“总带宽 + 按 IP 限速”，对应原 nft-qos 的全局限速与按设备限速）
#   - quickfile：上游注明与 luci-app-run 的 nginx 配置冲突，为保证 RUN 安装器与 Web 可用，本固件不集成
#   - mihomo 包：25.12 无此包；openclash 由 build25.sh 自动下载 clash_meta 内核
# =============================================================================

# ---- 第三方 apk（wukongdaily/apk 仓库 run/x86，自动整理到 packages/）----
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-lucky lucky luci-i18n-lucky-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES bandix luci-app-bandix luci-i18n-bandix-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-taskplan luci-i18n-taskplan-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-partexp luci-i18n-partexp-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-theme-carbon"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-theme-aurora luci-app-aurora-config luci-i18n-aurora-config-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-run"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-store"

# ---- 官方 25.12.3 源内插件 ----
# OpenClash 依赖：clash_meta(alpha v2) 由 kevin-extra-apks.sh 放入 files/etc/openclash/core/
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-openclash luci-compat ruby ruby-yaml kmod-tun kmod-inet-diag kmod-nft-tproxy kmod-nft-socket ipset ip-full unzip bash curl"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES ddns-go luci-app-ddns-go luci-i18n-ddns-go-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES appfilter luci-app-appfilter luci-i18n-appfilter-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES tailscale luci-app-tailscale-community luci-i18n-tailscale-community-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-unblockneteasemusic"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-diskman luci-i18n-diskman-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-filemanager luci-i18n-filemanager-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ramfree luci-i18n-ramfree-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES miniupnpd-nftables luci-app-upnp luci-i18n-upnp-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES ttyd luci-app-ttyd luci-i18n-ttyd-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES etherwake luci-app-wol luci-i18n-wol-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES rtp2httpd luci-app-rtp2httpd luci-i18n-rtp2httpd-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-eqos luci-i18n-eqos-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-theme-argon"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-i18n-base-zh-cn luci-proto-ppp"

# ---- 由 shell/kevin-extra-apks.sh 从上游 release 下载 apk ----
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-advancedplus luci-i18n-advancedplus-zh-cn"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-easytier luci-i18n-easytier-zh-cn easytier"
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-watchdog luci-i18n-watchdog-zh-cn watchdog"
