# ============= KEVIN 定制：额外第三方 apk（上游 release 直下）=============
mkdir -p /home/build/immortalwrt/packages

# ---- OpenClash：改用 Developer 分支最新构建（0.48.027）+ 最新 alpha 内核 linux-amd64-v2 ----
# 说明：
#  - 0.48.027 为 vernesong/OpenClash `package` 分支 dev 目录的官方预编译产物（dev 分支 HEAD 0.48.028
#    因上游 CI 下载 SDK 失败尚未产出 apk，暂用官方最新可用的 dev 构建）。
#  - 内核取 core 分支 dev 目录（对应 dev/core_version = alpha-gc37e1a3）的 linux-amd64-v2.tar.gz，
#    v2 为 x86-64-v2 指令集构建（J1900 支持 SSE4.2/POPCNT，v3 的 AVX2 不支持）。
if echo "$PACKAGES" | grep -q "luci-app-openclash"; then
    echo "⬇️ 下载 OpenClash Developer 版 apk (0.48.027)..."
    if wget -q -O /tmp/oc_dev.apk \
        "https://raw.githubusercontent.com/vernesong/OpenClash/package/dev/luci-app-openclash-0.48.027.apk" \
        && [ $(wc -c < /tmp/oc_dev.apk) -gt 1000000 ]; then
        rm -f /home/build/immortalwrt/packages/luci-app-openclash-*.apk
        cp /tmp/oc_dev.apk /home/build/immortalwrt/packages/luci-app-openclash-0.48.027.apk
        echo "✅ OpenClash dev 0.48.027 apk 已就位: $(ls -lh /home/build/immortalwrt/packages/luci-app-openclash-0.48.027.apk | awk '{print $5}')"
    else
        echo "⚠️ OpenClash dev apk 下载失败，保留上游已下载的 release 版"
    fi

    echo "⬇️ 下载 OpenClash alpha 内核 (clash-linux-amd64-v2, alpha-gc37e1a3)..."
    if wget -q -O /tmp/meta_v2.tar.gz \
        "https://raw.githubusercontent.com/vernesong/OpenClash/core/dev/meta/clash-linux-amd64-v2.tar.gz" \
        && [ $(wc -c < /tmp/meta_v2.tar.gz) -gt 1000000 ]; then
        mkdir -p files/etc/openclash/core
        tar -xOzf /tmp/meta_v2.tar.gz clash > files/etc/openclash/core/clash_meta || \
          tar -xOzf /tmp/meta_v2.tar.gz > files/etc/openclash/core/clash_meta
        chmod +x files/etc/openclash/core/clash_meta
        echo "✅ alpha 内核已替换为 v2: $(ls -lh files/etc/openclash/core/clash_meta | awk '{print $5}')"
    else
        echo "⚠️ alpha 内核下载失败，保留上游下载的 v1 内核"
    fi
fi

if echo "$PACKAGES" | grep -q "luci-app-advancedplus"; then
    echo "⬇️ 下载 advancedplus apk (sirpdboy v1.8.7)..."
    wget -q -P /home/build/immortalwrt/packages/ \
      https://github.com/sirpdboy/luci-app-advancedplus/releases/download/v1.8.7/luci-app-advancedplus-1.8.7-r20251116.apk \
      https://github.com/sirpdboy/luci-app-advancedplus/releases/download/v1.8.7/luci-i18n-advancedplus-zh-cn-0.apk \
      || echo "⚠️ advancedplus 下载失败"
fi

if echo "$PACKAGES" | grep -q "luci-app-easytier"; then
    echo "⬇️ 下载 easytier apk (EasyTier v2.6.4 SNAPSHOT)..."
    wget -q -O /tmp/easytier.zip "https://github.com/EasyTier/luci-app-easytier/releases/download/v2.6.4/EasyTier-v2.6.4-x86_64-SNAPSHOT.zip"
    rm -rf /tmp/j-et && mkdir -p /tmp/j-et
    (unzip -o -q /tmp/easytier.zip -d /tmp/j-et || busybox unzip -o /tmp/easytier.zip -d /tmp/j-et || python3 -c "import zipfile; zipfile.ZipFile('/tmp/easytier.zip').extractall('/tmp/j-et')")
    for f in /tmp/j-et/*.apk; do
      case "$f" in *noweb*) ;; *) cp "$f" /home/build/immortalwrt/packages/ ;; esac
    done
fi

if echo "$PACKAGES" | grep -q "luci-app-watchdog"; then
    echo "⬇️ 下载 watchdog apk (sirpdboy v1.0.8 SNAPSHOT)..."
    wget -q -O /tmp/watchdog.tar.gz "https://github.com/sirpdboy/luci-app-watchdog/releases/download/v1.0.8/SNAPSHOT-x86_64.tar.gz"
    rm -rf /tmp/j-wd && mkdir -p /tmp/j-wd && tar -xzf /tmp/watchdog.tar.gz -C /tmp/j-wd
    find /tmp/j-wd -name "*.apk" -exec cp {} /home/build/immortalwrt/packages/ \;
fi

ls -lah /home/build/immortalwrt/packages/ | grep -iE "advancedplus|easytier|watchdog|openclash" || true
